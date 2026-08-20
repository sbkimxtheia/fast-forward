import 'dart:async';
import 'dart:ffi';
import 'dart:io';
import 'dart:isolate';

import 'package:ff_common/logging/logger.dart';
import 'package:ff_common/proto/tunnel.pb.dart';
import 'package:ff_common/util/iterable.dart';
import 'package:ff_relay/tunnel/creation_option.dart';
import 'package:ff_relay/tunnel/tunnel.dart';
import 'package:ff_relay/worker/info.dart';
import 'package:ff_relay/worker/message.dart';
import 'package:mutex/mutex.dart';

class TunnelWorker {
  final int id;
  late final logger = Logger('worker-${id.toString().padLeft(2, '0')}', 115);

  final SendPort mainSendPort;
  final ReceivePort receivePort = ReceivePort();

  final List<Tunnel> tunnels = [];
  final _tunnelMutex = Mutex();

  Timer? _syncTimer;

  bool _disposing = false;

  TunnelWorker({
    required this.id,
    required this.mainSendPort,
  });

  // lifecycle

  void start() {
    logger.info('starting worker with send port: ${mainSendPort.nativePort}');

    _sendMessageToHolder(W2HWorkerInitiatedMessage(sendPort: receivePort.sendPort));
    receivePort.listen(_onHolderMessage);

    _syncTimer?.cancel();
    _syncTimer = Timer.periodic(
      const Duration(seconds: 1),
      (timer) {
        final tick = timer.tick;
        if (tunnels.isEmpty && tick % 5 != 0) {
          return;
        }
        _syncStatusToHolder();
      },
    );
    _syncStatusToHolder();
  }

  Future<bool> dispose() async {
    logger.info('disposing worker ...');

    if (_disposing) {
      logger.warning('dispose called while already disposing, ignoring');
      return false;
    }

    _disposing = true;
    _syncTimer?.cancel();

    // stop tunnels
    for (final tunnel in tunnels.toList()) {
      final info = await tunnel.stop(
        reason: 'worker-dispose',
        invokeOnStoppedCallback: false,
      );
      await _onTunnelStopped(tunnel);
    }
    tunnels.clear();
    return true;
  }

  void _syncStatusToHolder() {
    _sendMessageToHolder(W2HWorkerStateSyncMessage(workerInfo: gatherInfo()));
  }

  // tunnel

  Future<Tunnel?> createTunnel(TunnelCreateOption opt) async {
    return await _tunnelMutex.protect(() async {
      logger.info('preparing to create tunnel with id ${opt.id}');

      if (_disposing) {
        logger.warning('worker is disposing, cannot create tunnel now');
        return null;
      }

      if (tunnels.any((t) => t.id == opt.id)) {
        logger.warning('tunnel with id ${opt.id} already exists, skipping creation');
        return null;
      }

      final ports = opt.publicPorts;
      final conflict = tunnels.any((t) => t.publicPorts.any((p) => ports.contains(p)));
      if (conflict) {
        logger.warning('port conflict detected for tunnel ${opt.id}, skipping creation');
        return null;
      }

      final tunnel = Tunnel(
        key: opt.key,
        id: opt.id,
        hostAddress: opt.hostAddress,
        callbackAddress: opt.callbackAddress,
        callbackToken: opt.callbackToken,
        password: opt.password,
        controlPort: opt.controlPort,
        hostPort: opt.hostPort,
        guestPort: opt.guestPort,
        customData: opt.customData,
        securityConfig: opt.securityConfig,
        // protocolTypes: , // TODO
        onStopped: _onTunnelStopped,
      );

      final started = await tunnel.start();

      if (!started) {
        logger.warning('failed to start tunnel with id ${opt.id}, skipping');
        return null;
      }

      tunnels.add(tunnel);
      logger.info('tunnel with id ${opt.id} created and listening on ports ${opt.publicPorts}');
      return tunnel;
    });
  }

  Future<TunnelInfo?> stopTunnel(String key, String reason) async {
    final tunnel = tunnels.firstWhereOrNull((t) => t.key == key);
    if (tunnel == null) {
      logger.warning('requested to stop tunnel with key $key, but no such tunnel found');
      return null;
    }

    final info = await tunnel.stop(reason: reason, invokeOnStoppedCallback: false);
    await _onTunnelStopped(tunnel);
    return info;
  }

  Future<void> _onTunnelStopped(Tunnel tunnel) async {
    logger.info('tunnel with key ${tunnel.key} stopped');

    final removed = tunnels.remove(tunnel);
    if (!removed) {
      logger.warning('stopped tunnel with key ${tunnel.key} not found in tunnels list, maybe already removed?');
      return;
    }
    _sendMessageToHolder(W2HTunnelStoppedMessage(info: tunnel.asInfo()));
    await Future.delayed(const Duration(milliseconds: 500));
  }

  // message

  void _sendMessageToHolder(WorkerToHolderMessage message) {
    mainSendPort.send(message);
  }

  void _onHolderMessage(dynamic msg) async {
    // sanity check
    if (msg is! HolderToWorkerMessage) {
      logger.warning('received unknown message from holder: ${msg.runtimeType}');
      return;
    }

    // request
    if (msg is HolderToWorkerRequest) {
      final response = await _handleRequest(msg as dynamic);
      _sendMessageToHolder(response);
      return;
    }

    switch (msg) {
      default:
        logger.warning('received unhandled message from holder: ${msg.runtimeType}');
        return;
    }
  }

  Future<WorkerToHolderResponse> _handleRequest(
    HolderToWorkerRequest request,
  ) async {
    switch (request) {
      // worker : stop
      case H2WWorkerStopRequest(requestId: final requestId):
        final disposed = await dispose();
        return W2HWorkerStopResponse(requestId: requestId, disposed: disposed);

      // tunnel : creation
      case H2WTunnelCreateRequest request:
        final created = await createTunnel(request.option);
        return W2HTunnelCreatedResponse(requestId: request.requestId, info: created?.asInfo());

      case H2WTunnelStopRequest request:
        final info = await stopTunnel(request.tunnelKey, request.reason);
        return W2HTunnelStopResponse(requestId: request.requestId, info: info);

      default:
        return W2HErrorResponse(
          requestId: request.requestId,
          errorMessage: 'no handler implemented for request type ${request.runtimeType}',
        );
    }
  }

  // info

  WorkerInfo gatherInfo() {
    return WorkerInfo(
      timestamp: DateTime.now().millisecondsSinceEpoch,
      tunnels: tunnels.map((t) => t.asInfo()).toList(),
    );
  }
}

void tunnelWorkerEntryPoint((SendPort mainSendPort, int index) arg) {
  final worker = TunnelWorker(
    id: arg.$2,
    mainSendPort: arg.$1,
  );
  worker.start();
}
