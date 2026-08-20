import 'dart:async';
import 'dart:ffi';
import 'dart:io';
import 'dart:isolate';

import 'package:ff_common/bridge/snapshot_extension.dart';
import 'package:ff_common/logging/logger.dart';
import 'package:ff_common/proto/tunnel.pb.dart';
import 'package:ff_common/tunnel/snapshot_extensions.dart';
import 'package:ff_common/util/iterable.dart';
import 'package:ff_relay/tunnel/creation_option.dart';
import 'package:ff_relay/tunnel/tunnel.dart';
import 'package:ff_relay/worker/info.dart';
import 'package:ff_relay/worker/message.dart';
import 'package:ff_relay/worker/worker.dart';
import 'package:ff_relay/worker/worker_holder_event.dart';
import 'package:mutex/mutex.dart';

class TunnelWorkerHolder {
  // region Fields

  final int index;
  late final logger = Logger('holder-${index.toString().padLeft(2, '0')}', 116);

  // isolate, ports
  final Isolate isolate;
  late final SendPort _sendPort;
  final ReceivePort receivePort, exitReceivePort, errorReceivePort;
  final List<StreamSubscription> _receivePortSubs = [];
  final Map<String, Completer<WorkerToHolderResponse>> _pendingRequests = {};

  late final _isolateExitCompleter = Completer<void>();

  // lifecycle
  late final _stateStreamController = StreamController<TunnelWorkerHolderEvent?>.broadcast();
  late final stateStream = _stateStreamController.stream;
  final _initCompleter = Completer<bool>();
  bool _disposing = false;

  // info
  WorkerInfo? _lastInfo;

  WorkerInfo? get lastInfo => _lastInfo;

  Future<bool> get initialized => _initCompleter.future;

  TunnelWorkerHolder({
    required this.index,
    required this.isolate,
    required this.receivePort,
    required this.exitReceivePort,
    required this.errorReceivePort,
  }) {
    final rpSub = receivePort.listen(_onWorkerMessage);
    final errorRpSub = errorReceivePort.listen(_onIsolateError);
    final exitRpSub = exitReceivePort.listen(_onIsolateExit);

    _receivePortSubs.addAll([rpSub, exitRpSub, errorRpSub]);
  }

  // endregion

  // region Lifecycle

  int? get busyLevel {
    final info = _lastInfo;
    if (info == null) return null;
    int level = 0;
    for (var tunnel in info.tunnels) {
      level += 5;
      level += (20 * (tunnel.statusSnapshot.bridges.where((b) => b.isActive).length));
    }

    return level;
  }

  void _notifyStateChange([TunnelWorkerHolderEvent? event]) {
    _stateStreamController.add(event);
  }

  Future<void> dispose() async {
    logger.info('disposing ...');

    if (_disposing) {
      logger.warning('dispose called while already disposing, ignoring');
      return;
    }

    _disposing = true;
    _notifyStateChange();

    logger.info('sent stop request to worker, waiting for response ...');
    final response = await _sendRequestToWorker(H2WWorkerStopRequest(), timeout: Duration(seconds: 25));
    if (response == null) {
      logger.warning('failed to dispose worker, no response from worker, but proceeding with dispose process');
    }

    logger.info('killing isolate ...');
    isolate.kill(priority: Isolate.immediate);

    logger.info('waiting for isolate to exit ...');
    await _isolateExitCompleter.future.timeout(
      Duration(seconds: 10),
      onTimeout: () {
        logger.warning('isolate did not exit within timeout, proceeding with dispose process');
      },
    );

    for (var sub in _receivePortSubs) {
      await sub.cancel();
    }
    _notifyStateChange();
    _stateStreamController.close();

    logger.info('disposed');
    return;
  }

  // endregion

  // region Tunnel Control

  Future<TunnelInfo?> createTunnel(TunnelCreateOption option) async {
    logger.info(
      'requesting tunnel creation with id ${option.id} and ports [${option.hostPort}, ${option.guestPort}, ${option.controlPort}]',
    );

    final result = await _sendRequestToWorker(H2WTunnelCreateRequest(option: option));
    if (result == null) {
      logger.warning('failed : failed from worker');
      return null;
    }

    return result.info;
  }

  Future<TunnelInfo?> stopTunnelByKey(String key, {required String reason}) async {
    logger.info('requesting tunnel stop with key $key');

    final lastInfo = _lastInfo;
    if (lastInfo == null) {
      logger.warning('cannot stop tunnel with key $key, worker info is not available');
      return null;
    }

    final tunnel = lastInfo.tunnels.firstWhereOrNull((t) => t.key == key);
    if (tunnel == null) {
      logger.warning('cannot stop tunnel with key $key, tunnel is not found in worker info');
      return null;
    }

    final response = await _sendRequestToWorker(H2WTunnelStopRequest(tunnelKey: key, reason: reason));
    if (response == null) {
      logger.warning('failed to stop tunnel with key $key, no response from worker');
      return null;
    }

    return response.info;
  }

  // endregion

  // region Message Interaction with Worker

  void _sendMessageToWorker(HolderToWorkerMessage message) {
    _sendPort.send(message);
  }

  Future<TResponse?> _sendRequestToWorker<TRequest extends HolderToWorkerRequest<TResponse>, TResponse extends WorkerToHolderResponse>(
    TRequest request, {
    Duration timeout = const Duration(seconds: 10),
  }) async {
    final responseCompleter = Completer<TResponse>();
    _pendingRequests[request.requestId] = responseCompleter;
    _sendMessageToWorker(request);
    try {
      final response = await responseCompleter.future.timeout(timeout);

      if (response is W2HErrorResponse) {
        logger.warning('request ${request.runtimeType} with id ${request.requestId} failed with error: ${response.errorMessage}');
        return null;
      }
      return response;
    } on TimeoutException {
      logger.warning('request ${request.runtimeType} with id ${request.requestId} timed out');
      _pendingRequests.remove(request.requestId);
      return null;
    }
  }

  void _onWorkerMessage(dynamic message) {
    if (message is! WorkerToHolderMessage) {
      logger.warning('received unknown message from worker: ${message.runtimeType}');
      return;
    }

    if (message is WorkerToHolderResponse) {
      final completer = _pendingRequests[message.requestId];
      if (completer == null) {
        logger.warning('received response for unknown request id ${message.requestId}');
        return;
      }

      completer.complete(message as dynamic);
      return;
    }

    switch (message) {
      // worker : init
      case W2HWorkerInitiatedMessage init:
        logger.info('worker initiated with send port: ${init.sendPort.nativePort}');
        _sendPort = init.sendPort;
        _initCompleter.complete(true);
        break;

      // worker : sync
      case W2HWorkerStateSyncMessage sync:
        _lastInfo = sync.workerInfo;
        _notifyStateChange();
        return;

      // tunnel : stop
      case W2HTunnelStoppedMessage(info: final info):
        _lastInfo?.tunnels.removeWhere((t) => t.key == info.key);
        _notifyStateChange(TunnelStoppedEvent(tunnelInfo: info));
        break;

      // default
      default:
        logger.warning('received unhandled message from worker: ${message.runtimeType}');
        return;
    }
  }

  // endregion

  // region Worker Lifecycle Handlers

  void _onIsolateExit(dynamic message) {
    logger.info('isolate exited');
    logger.info('exit message: $message');

    if (!_disposing) {
      logger.warning('isolate exited unexpectedly without dispose being called, maybe due to an error?');
    }

    _isolateExitCompleter.complete(null);
  }

  void _onIsolateError(dynamic message) {
    logger.error('isolate error');
    logger.error('exception : ${message[0]}');
    logger.error('stack trace : ${message[1]}');
    // errorsAreFatal is set to false, so the isolate will not exit on error
  }

  // endregion

  // region Static

  static final globalLogger = Logger('workers', 33);

  static Future<TunnelWorkerHolder?> create({
    required int index,
  }) async {
    try {
      globalLogger.info('starting worker $index with new isolate ...');

      final rp = ReceivePort();
      final exitRp = ReceivePort();
      final errorRp = ReceivePort();
      final isolate = await Isolate.spawn(
        tunnelWorkerEntryPoint,
        (rp.sendPort, index),
        debugName: 'worker-$index',
        onExit: exitRp.sendPort,
        onError: errorRp.sendPort,
        errorsAreFatal: false,
      );

      final worker = TunnelWorkerHolder(
        index: index,
        isolate: isolate,
        receivePort: rp,
        exitReceivePort: exitRp,
        errorReceivePort: errorRp,
      );

      globalLogger.info('waiting for worker $index to initialize...');
      await worker.initialized;

      globalLogger.info('worker $index initialized successfully');
      return worker;
    }
    // err
    catch (e, stt) {
      globalLogger.error('failed to start worker $index', e, stt);
      return null;
    }
  }

  // endregion
}
