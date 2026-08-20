import 'dart:async';

import 'package:ff_relay/bandwidth/limiter.dart';
import 'package:ff_relay/bandwidth/limiter_dummy.dart';
import 'package:http/http.dart' as http;
import 'package:ff_common/logging/logger.dart';
import 'package:ff_common/proto/tunnel.pb.dart';
import 'package:ff_relay/relay/port_pool.dart';
import 'package:ff_relay/tunnel/creation_option.dart';
import 'package:ff_relay/worker/worker_holder.dart';
import 'package:ff_relay/worker/worker_holder_event.dart';
import 'package:mutex/mutex.dart';
import 'package:uuid/uuid.dart';

class FastForwardRelay {
  final logger = Logger('relay', 123);
  final String relayToken;

  // late final api = FastForwardApiForRelay(debugMode: false, agent: 'FastForwardRelay;', relayToken: relayToken);
  final FFRelayPortPool portPool = FFRelayPortPool(randomPortStart: 10000, randomPortEnd: 20000);
  final BandwidthLimiter bandwidthLimiter = BandwidthLimiter.ofPlatform();

  late final List<TunnelWorkerHolder> workers;
  final List<StreamSubscription> _workerStateSubscriptions = [];

  final _stateStreamController = StreamController<int>.broadcast();
  late final stateStream = _stateStreamController.stream;

  int _tunnelIdCounter = 0;

  bool get busy => _tunnelMutex.isLocked;
  final _tunnelMutex = Mutex();

  // ctor
  FastForwardRelay._({
    required this.relayToken,
    required this.workers,
  });

  static Future<FastForwardRelay> create({
    int workerCount = 4,
    required String relayToken,
  }) async {
    final workers = <TunnelWorkerHolder>[];

    for (int i = 0; i < workerCount; i++) {
      await Future.delayed(const Duration(milliseconds: 100)); // 워커 생성 간 약간의 딜레이
      final worker = await TunnelWorkerHolder.create(
        index: i,
      );
      if (worker == null) {
        throw Exception('Failed to create worker $i');
      }

      workers.add(worker);
    }

    final relay = FastForwardRelay._(
      workers: workers,
      relayToken: relayToken,
    );

    return relay;
  }

  // lifecycle

  Future<bool> init() async {
    logger.info('initializing relay ...');

    logger.info('initializing ${workers.length} workers...');
    for (var worker in workers) {
      final sub = worker.stateStream.listen((event) => _onWorkerState(worker, event));
      _workerStateSubscriptions.add(sub);
    }

    logger.info('initializing bandwidth limiter...');
    if (bandwidthLimiter is DummyBandwidthLimiter) {
      logger.warning('BandwidthLimiter is DummyBandwidthLimiter, no actual bandwidth limits will be applied');
    }
    final limiterInit = await bandwidthLimiter.init();
    if (!limiterInit) {
      logger.warning('failed to initialize bandwidth limiter');
      return false;
    }
    return true;
  }

  Future<void> dispose() async {
    for (var worker in workers) {
      await worker.dispose();
    }

    for (var sub in _workerStateSubscriptions) {
      await sub.cancel();
    }
  }

  // worker

  void _onWorkerState(TunnelWorkerHolder worker, TunnelWorkerHolderEvent? event) async {
    switch (event) {
      case TunnelStoppedEvent(tunnelInfo: final info):
        logger.info('tunnel with key ${info.key} stopped');

        // release
        await portPool.releasePorts([info.hostPort, info.guestPort, info.controlPort]);
        await Future.wait([
          bandwidthLimiter.removeIngressLimit(info.controlPort),
          bandwidthLimiter.removeIngressLimit(info.guestPort),
          bandwidthLimiter.removeEgressLimit(info.guestPort),
          bandwidthLimiter.removeIngressLimit(info.hostPort),
          bandwidthLimiter.removeEgressLimit(info.hostPort),
        ]);

        // callback
        logger.info('sending tunnel-stop callback to : ${info.callbackAddress} ...');
        try {
          final response = await http.post(
            Uri.parse(info.callbackAddress),
            headers: {
              'Callback-Key': info.key,
              'Callback-Event': 'tunnel-stop',
              'Callback-Token': '${info.callbackToken}',
              'Content-Type': 'application/octet-stream',
            },
            body: info.writeToBuffer(),
          );
          if (response.statusCode == 200) {
            logger.info('callback request successful\nbody : ${response.body}');
          } else {
            logger.warning('callback request failed with status code ${response.statusCode}');
          }
        } catch (e, stt) {
          logger.error('failed to send callback request', e, stt);
        }
        break;

      case null:
        break;

      default:
        logger.warning('unhandled worker event: $event');
        break;
    }
  }

  TunnelWorkerHolder? getMaxIdleWorker() {
    logger.info('selecting max idle worker among ${workers.length} workers');
    TunnelWorkerHolder? result;
    var minLevel = 100000000000;
    for (var worker in workers) {
      final busyLevel = worker.busyLevel;
      if (busyLevel == null) {
        continue;
      }

      if (busyLevel < minLevel) {
        minLevel = busyLevel;
        result = worker;
      }
    }

    logger.info('selected worker ${result?.index} with busy level $minLevel');
    return result;
  }

  // region Tunnel

  Future<TunnelInfo?> createTunnel({
    int? guestPort,
    String? customData,
    required int bandwidthLimit,
    required String callbackAddress,
    required String callbackToken,
    required String key,
    required String hostAddress,
    TunnelSecurityConfig? securityConfig,
  }) async {
    logger.info('creating tunnel...');
    await _tunnelMutex.acquire();

    if (guestPort != null) {
      if (!await portPool.isPortAvailable(guestPort)) {
        logger.warning('requested guest port $guestPort is not available');
        _tunnelMutex.release();
        return null;
      }
    }

    final acquiredPorts = await portPool.acquireUnreservedPorts(guestPort == null ? 3 : 2);
    if (acquiredPorts == null) {
      logger.warning('failed to acquire ports for new tunnel');
      _tunnelMutex.release();
      return null;
    }

    final ports = guestPort != null ? [acquiredPorts[0], acquiredPorts[1], guestPort] : acquiredPorts;
    guestPort ??= ports[2];
    final [hostPort, controlPort, _] = ports;

    try {
      // gain worker
      final worker = getMaxIdleWorker();
      if (worker == null) {
        logger.warning('no available worker to create tunnel');
        throw StateError('no available worker to create tunnel');
      }

      // ports
      final bandwidthLimitKb = bandwidthLimit ~/ 1024;
      logger.info('limiting bandwidth with ${bandwidthLimitKb}kbps ...');
      final limits = await Future.wait([
        bandwidthLimiter.limitIngress(controlPort, 1), // control in
        bandwidthLimiter.limitIngress(guestPort, bandwidthLimitKb), // guest in
        bandwidthLimiter.limitEgress(guestPort, bandwidthLimitKb), // guest out
        bandwidthLimiter.limitIngress(hostPort, bandwidthLimitKb), // host in
        bandwidthLimiter.limitEgress(hostPort, bandwidthLimitKb), // host out
      ]);
      logger.info('bandwidth limit results: ${limits.join(', ')}');
      if (limits.contains(false)) {
        logger.warning('failed to apply bandwidth limits, aborting tunnel creation');
        throw StateError('failed to apply bandwidth limits');
      }

      final id = _tunnelIdCounter += 10;
      final password = 'ff_tnl_pw_${Uuid().v4()}-${Uuid().v4()}-${Uuid().v4()}';

      final snapshot = await worker.createTunnel(
        TunnelCreateOption(
          key: key,
          id: id,
          password: password,
          hostAddress: hostAddress,
          callbackAddress: callbackAddress,
          callbackToken: callbackToken,
          customData: customData,
          hostPort: hostPort,
          guestPort: guestPort,
          controlPort: controlPort,
          securityConfig:
              securityConfig ??
              TunnelSecurityConfig(
                allowWhitelistOnly: false,
                blacklist: [],
                blockSimultaneousSameHost: false,
                whitelist: [],
              ),
        ),
      );
      if (snapshot == null) {
        logger.warning('worker failed to create tunnel');
        throw StateError('worker failed to create tunnel');
      }

      logger.info('tunnel created with id ${snapshot.id}');
      return snapshot;
    }
    // err
    catch (e, stt) {
      logger.error('exception while creating tunnel', e, stt);
      await portPool.releasePorts(acquiredPorts);
      await Future.wait([
        bandwidthLimiter.removeIngressLimit(controlPort),
        bandwidthLimiter.removeIngressLimit(guestPort),
        bandwidthLimiter.removeEgressLimit(guestPort),
        bandwidthLimiter.removeIngressLimit(hostPort),
        bandwidthLimiter.removeEgressLimit(hostPort),
      ]);
      return null;
    }
    // fin
    finally {
      _tunnelMutex.release();
    }
  }

  Future<List<TunnelInfo>> listTunnels() async {
    final snapshots = <TunnelInfo>[];
    for (var worker in workers) {
      final workerSnapshots = worker.lastInfo?.tunnels ?? [];
      snapshots.addAll(workerSnapshots);
    }

    return snapshots;
  }

  Future<TunnelInfo?> getTunnelByKey(String key) async {
    for (var worker in workers) {
      final workerSnapshots = worker.lastInfo?.tunnels ?? [];
      for (var snapshot in workerSnapshots) {
        if (snapshot.key == key) {
          return snapshot;
        }
      }
    }

    return null;
  }

  Future<TunnelInfo?> stopTunnelByKey(String key, String reason) async {
    for (var worker in workers) {
      final workerSnapshots = worker.lastInfo?.tunnels ?? [];
      for (var snapshot in workerSnapshots) {
        if (snapshot.key == key) {
          final info = await worker.stopTunnelByKey(snapshot.key, reason: reason);
          if (info == null) {
            logger.warning('failed to stop tunnel with key $key');
            return null;
          }
          logger.info('tunnel with key $key stopped successfully');
          return info;
        }
      }
    }

    logger.warning('no tunnel found with key $key to stop');
    return null;
  }

  // endregion
}
