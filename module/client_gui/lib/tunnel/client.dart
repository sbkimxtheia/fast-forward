import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:ff_client_gui/bridge/bridge_tcp.dart';
import 'package:ff_client_gui/bridge/bridge_udp.dart';
import 'package:ff_client_gui/bridge/traffic_recoder.dart';
import 'package:ff_client_gui/core.dart';
import 'package:ff_client_gui/notification/manager.dart';
import 'package:ff_client_gui/notification/notification.dart';
import 'package:ff_client_gui/relay/region.dart';
import 'package:ff_client_gui/tunnel/ip_cache.dart';
import 'package:ff_common/bridge/snapshot_extension.dart';
import 'package:ff_common/logging/logger.dart';
import 'package:ff_common/proto/address.pb.dart';
import 'package:ff_common/proto/ip.pb.dart';
import 'package:ff_common/proto/message_h2r.pb.dart';
import 'package:ff_common/proto/message_r2h.pb.dart';
import 'package:ff_common/proto/tunnel.pb.dart' hide BridgeTrafficRecord;
import 'package:ff_common/time/time.dart';
import 'package:ff_common/traffic/snapshot.dart';
import 'package:ff_common/traffic/traffic_formatter.dart';
import 'package:ff_common/tunnel/security_config.dart';
import 'package:ff_common/tunnel/snapshot_extensions.dart';
import 'package:ff_common/util/address.dart';
import 'package:ff_common/util/iterable.dart';
import 'package:ff_common/util/protobuf_manager.dart';
import 'package:ff_common/util/socket.dart';
import 'package:mutex/mutex.dart';
import 'package:uuid/uuid.dart';

import '../bridge/bridge.dart';
import 'control_socket.dart';

class TunnelHostClient {
  late final logger = Logger('tunnel-${id.toString().padLeft(3, '0')}', 120, 1);
  final int id;
  final String sessionKey = Uuid().v4();
  final clientName = FastForwardClientCore.clientName;
  final DateTime localStartTime = DateTime.now();

  final RelayRegion region;
  final InternetAddress relayIp;
  final String tunnelKey, password;

  final int localGamePort;

  //
  bool _disposing = false;
  bool _disposed = false;

  // control socket
  final int controlPort;
  final ProtocolType protocolType;
  ControlSocketWrapper? _controlSocket;

  // bridge
  final bridgeTrafficRecordRetentionDuration = Duration(minutes: 5);
  final bridgeVerificationDuration = Duration(seconds: 8);
  final _bridgeMutex = Mutex();
  final List<Bridge> bridges = [];
  final List<Address> bridgeFailedGuests = [];
  final Map<int, BridgeTrafficRecorder> bridgeTrafficRecorders = {};
  final Map<String, IpInfoCache> ipInfoCaches = {};

  BridgeTrafficRecord? _fastestBridgeTrafficRecord;

  // state
  final _stateStreamController = StreamController<int>.broadcast();
  late final stateStream = _stateStreamController.stream;

  // status
  TunnelStatusSnapshot? _lastStatusSnapshot;
  int? _lastStatusSyncTime;
  TunnelEndData? _endData;

  // security
  TunnelSecurityConfig? _securityConfig;
  String? _securityConfigUpdateWaitingKey;
  final List<NewConnectionRejectedPayload> rejectedConnections = [];

  TunnelHostClient({
    required this.id,
    required this.relayIp,
    required this.region,
    required this.tunnelKey,
    required this.password,
    required this.controlPort,
    required this.localGamePort,
    this.protocolType = ProtocolType.TCP,
  });

  // lifecycle

  Duration uptime() {
    return DateTime.now().difference(localStartTime);
  }

  Future<bool> start() async {
    // start
    logger.info('starting tunnel host client for region ${region.relayId} ...');
    final connectTime = FastForwardTime.nowMs();

    final protobuf = ProtobufManager();
    await _controlSocket?.destroy();
    _controlSocket = null;

    // connect to control socket
    logger.info('connecting to control socket ${region.address}:${controlPort} ...');
    final controlSocket = await Socket.connect(region.address, controlPort);
    logger.info('connected to control socket.');

    // prepare protobuf manager

    // listen for verification response
    logger.info('preparing to listen for verification response from control socket ...');
    final verificationCompleter = Completer<R2HControlSocketVerifiedPayload?>();
    final controlSocketStream = controlSocket.asBroadcastStream();
    final verificationSub = controlSocketStream.listen((data) {
      final packet = protobuf.receivePacket(data);
      if (packet == null) return;

      R2HControlSocketVerifiedPayload verifiedPacket;
      try {
        verifiedPacket = R2HControlSocketVerifiedPayload.fromBuffer(packet);
      } catch (e) {
        logger.warning('received invalid verification response, verification failed.');
        verificationCompleter.complete(null);
        return;
      }

      logger.info('received verification response from control socket.');
      verificationCompleter.complete(verifiedPacket);
    });
    logger.info('now ready to receive verification response.');

    // send verification message
    logger.info('sending verification message to control socket ...');
    await Future.delayed(Duration(milliseconds: 1000));
    protobuf.addPacket(
      controlSocket,
      H2RControlSocketVerifyPacket(
        sessionKey: sessionKey,
        password: password,
        client: clientName,
      ).writeToBuffer(),
    );
    await controlSocket.flush();
    logger.info('verification message sent.');

    // wait for verification response with timeout
    logger.info('waiting for verification response from control socket ...');
    final verification = await verificationCompleter.future.timeout(
      Duration(seconds: 8),
      onTimeout: () {
        logger.warning('verification timed out');
        return null;
      },
    );
    await verificationSub.cancel();

    // on fail
    if (verification == null) {
      logger.warning('verification failed, closing control socket');
      controlSocket.destroy();
      return false;
    }

    // on success
    logger.info('verification successful.');
    final controlSocketProtobuf = ProtobufManager();
    _controlSocket = ControlSocketWrapper(
      protobuf: controlSocketProtobuf,
      guestPort: verification.guestPort,
      hostPort: verification.hostPort,
      socket: controlSocket,
      dataStream: controlSocketStream,
      connectTime: connectTime,
      startTime: FastForwardTime.nowMs(),
      onData: _onControlSocketMessage,
      onDone: _onControlSocketDone,
    );
    _lastStatusSnapshot = verification.statusSnapshot;
    _securityConfig = verification.securityConfig;
    logger.info('status snapshot : ${_lastStatusSnapshot?.summary()}');
    logger.info('security config : ${_securityConfig?.summary()}');
    _stateStreamController.add(0);
    return true;
  }

  Future<bool> stop() async {
    logger.info('stopping tunnel host client ...');
    final sent = await _sendControlMessage(
      H2RTunnelControlMessage(
        tunnelStop: TunnelStopPayload(),
      ),
    );
    if (sent == null) {
      logger.warning('failed to send tunnel stop message, but will proceed to dispose anyway.');
      logger.warning('force disposing tunnel host client after waiting 5 seconds ...');
      await Future.delayed(Duration(seconds: 5));
      if (!_disposing && !_disposed) {
        await _dispose();
      }
      return true;
    }

    logger.info('now waiting for tunnel stop message from relay server');
    return true;
  }

  Future<void> _dispose() async {
    logger.info('disposing tunnel host client ...');
    _disposing = true;
    _stateStreamController.add(0);

    for (final bridge in bridges) {
      await bridge.stop();
    }

    _controlSocket?.destroy();

    logger.info('tunnel host client disposed.');
    _disposed = true;
    _disposing = false;
    _stateStreamController.add(0);
    await _stateStreamController.close();
  }

  bool get disposing => _disposing;

  bool get disposed => _disposed;

  // ports
  int? get guestPort => _controlSocket?.guestPort;

  // region Status

  TunnelStatusSnapshot? get lastStatusSnapshot => _lastStatusSnapshot;

  TunnelSecurityConfig? get securityConfig => _securityConfig;

  int get lastStatusSyncTime => _lastStatusSyncTime ?? 0;

  bool get connected => _controlSocket != null;

  TunnelEndData? get endData => _endData;

  // endregion

  // security config

  bool get isUpdatingSecurityConfig => _securityConfigUpdateWaitingKey != null;

  Future sendSecurityConfigUpdate(TunnelSecurityConfig newConfig) async {
    if (_securityConfigUpdateWaitingKey != null) {
      return null;
    }

    final waitKey = Uuid().v4();
    final sent = await _sendControlMessage(
      H2RTunnelControlMessage(
        tunnelSecurityConfigUpdate: TunnelSecurityConfigUpdatePayload(
          key: waitKey,
          config: newConfig,
        ),
      ),
    );

    if (sent == null) {
      return null;
    }

    // TODO
    _securityConfig = null;
    _securityConfigUpdateWaitingKey = waitKey;
    _stateStreamController.add(0);
    logger.info('security config update sent, waiting for response ...');
  }

  // endregion

  // control socket (send)

  Future<int?> _sendControlMessage(H2RTunnelControlMessage message) async {
    logger.info('preparing to send control message (type: ${message.whichPayload()}) ...');

    final socket = _controlSocket;
    if (socket == null) {
      logger.warning('control socket is not connected, cannot send message');
      return null;
    }

    message.password = password;
    message.sessionKey = sessionKey;
    message.client = clientName;

    final len = ProtobufManager().addPacket(socket.socket, message.writeToBuffer());
    await socket.socket.flush();
    logger.info('control message sent successfully. bytes sent: $len');
    return len;
  }

  // control socket (receive)

  void _onControlSocketMessage(ControlSocketWrapper socket, Uint8List data) {
    final controlSocket = _controlSocket;

    if (controlSocket == null || controlSocket != socket) {
      logger.warning('received message from unknown socket, ignoring');
      return;
    }

    final packet = socket.protobuf.receivePacket(data);
    if (packet == null) {
      return;
    }

    R2HControlMessage message;
    try {
      message = R2HControlMessage.fromBuffer(packet);
    } catch (e) {
      logger.warning('received invalid control message, ignoring');
      socket.protobuf.clearReceiveBuffer(); //
      return;
    }

    if (_disposed || _disposing) {
      logger.warning('received message while disposing/disposed, ignoring');
      return;
    }

    // logger.info('received control message from control socket. (${message.whichPayload()}, ${packet.length} bytes)');
    _handleControlMessage(socket, message);
  }

  void _onControlSocketDone(ControlSocketWrapper socket, [(Object, StackTrace)? err]) async {
    final controlSocket = _controlSocket;
    if (controlSocket == null || controlSocket != socket) {
      logger.warning('received done from unknown socket, ignoring');
      return;
    }

    logger.warning('control socket done. error: ${err != null ? err.$1 : 'none'}');

    await controlSocket.destroy();
    _controlSocket = null;
    _stateStreamController.add(0);

    //
    _dispose();
  }

  void _handleControlMessage(ControlSocketWrapper socket, R2HControlMessage message) async {
    final whichPayload = message.whichPayload();
    switch (whichPayload) {
      // sync
      case R2HControlMessage_Payload.tunnelStatusSync:
        final payload = message.tunnelStatusSync;

        // set status snapshot and sync time
        // logger.info('received tunnel status sync message.');
        final localNow = DateTime.now();
        final bridgeTrafficRecordStartTime = localNow.subtract(bridgeTrafficRecordRetentionDuration);
        final status = _lastStatusSnapshot = payload.status;
        _lastStatusSyncTime = FastForwardTime.nowMs();

        // find removal bridges
        final removalLocalBridges = bridges.where((b) => b.uptime(localNow).inSeconds >= 10 && status.isInactiveBridgeId(b.id));
        for (final bridge in removalLocalBridges) {
          logger.warning('bridge ${bridge.id} (${bridge.runtimeType}) is marked as inactive by relay server, stopping it ...');
          bridge.stop();
        }

        // record bridge traffic
        BridgeTrafficRecord? fastestRecordAdded;
        for (final bridge in status.bridges) {
          if (bridge.hasExitData() || removalLocalBridges.any((b) => b.id == bridge.id)) {
            continue;
          }
          final recorder = bridgeTrafficRecorders[bridge.id] ??= _newBridgeTrafficRecorder();
          final record = recorder.record(
            guestToHost: bridge.guestToHostTraffic,
            hostToGuest: bridge.hostToGuestTraffic,
            timestamp: localNow,
          );
          if (fastestRecordAdded == null || record.fasterTraffic.isFasterThan(fastestRecordAdded.fasterTraffic)) {
            fastestRecordAdded = record;
          }
        }

        // update fastest traffic record
        _tryUpdateFastestBridge(fastestRecordAdded, bridgeTrafficRecordStartTime);

        // mark first
        _stateStreamController.add(0);

        // check tunnel end
        if (payload.status.hasEndData()) {
          _endData = payload.status.endData;
          logger.info('received tunnel end (disposing:${_endData?.disposing})');

          if (!_endData!.disposing) {
            if (!_disposing && !_disposed) {
              _dispose();
            }
          }
        }

        break;

      // new guest socket
      case R2HControlMessage_Payload.newGuestSocket:
        final payload = message.newGuestSocket;

        logger.info('new guest socket connected to relay, data bridge will be created.');
        logger.info('remote address : ${payload.remoteAddress.format()}, protocol : ${payload.protocolType.name}');

        final bridge = await _bridgeMutex.protect(
          () async => switch (payload.protocolType) {
            ProtocolType.TCP => _startTcpBridge(
              bridgeId: payload.bridgeId,
              pairingCode: payload.pairingCode,
              hostPort: socket.hostPort,
              remoteAddress: payload.remoteAddress,
            ),
            ProtocolType.UDP => _startUdpBridge(
              bridgeId: payload.bridgeId,
              pairingCode: payload.pairingCode,
              hostPort: socket.hostPort,
              remoteAddress: payload.remoteAddress,
            ),
            _ => null,
          },
        );

        if (bridge == null) {
          logger.warning('failed to create data bridge for new guest socket');
          NotificationManager.createNotification(
            Notification(title: 'failed to create data bridge', body: 'failed to create data bridge for new guest socket'),
          );
          break;
        }

        bridge.verified.then((verified) async {
          // wait a bit to avoid short-lived notification when guest disconnects immediately after connection
          // (like minecraft server list ping)
          await Future.delayed(Duration(seconds: 3));

          if (!bridges.contains(bridge)) {
            logger.info('skipping notification of short-lived bridge (${bridge.label})');
            return;
          }

          NotificationManager.createNotification(
            Notification(title: 'new guest socket', body: 'address : ${bridge.remoteAddress.format()}\nverified : ${verified}'),
          );
        });

        break;

      // security config update
      case R2HControlMessage_Payload.tunnelSecurityConfigUpdated:
        final payload = message.tunnelSecurityConfigUpdated;
        _securityConfig = payload.config;

        if (_securityConfigUpdateWaitingKey == payload.key) {
          _securityConfigUpdateWaitingKey = null;
        }

        logger.info('tunnel security config updated');
        _stateStreamController.add(0);
        break;

      // connection rejected
      case R2HControlMessage_Payload.newConnectionRejected:
        final payload = message.newConnectionRejected;
        logger.warning('new connection rejected by host. reason: ${payload.reason}');
        rejectedConnections.add(payload);
        _stateStreamController.add(0);
        NotificationManager.createNotification(
          Notification(title: 'guest connection rejected', body: 'reason : ${payload.reason.name}'),
        );
        break;

      // unknown
      default:
        logger.warning('received unknown control message type: $whichPayload');
    }
  }

  // bridge

  int get fastestBridgeTrafficSpeed => _fastestBridgeTrafficRecord?.fasterTraffic.speedBytesPerSecond ?? 0;

  BridgeTrafficRecorder _newBridgeTrafficRecorder() {
    return BridgeTrafficRecorder(recordRetentionDuration: bridgeTrafficRecordRetentionDuration);
  }

  void _tryUpdateFastestBridge(BridgeTrafficRecord? fastestRecordAdded, DateTime bridgeTrafficRecordStartTime) {
    if (_fastestBridgeTrafficRecord == null && fastestRecordAdded == null) {
      return;
    }

    final addedFastestRecord =
        _fastestBridgeTrafficRecord != null &&
        fastestRecordAdded != null &&
        fastestRecordAdded.fasterTraffic.isFasterThan(_fastestBridgeTrafficRecord!.fasterTraffic);

    if (_fastestBridgeTrafficRecord == null ||
        addedFastestRecord ||
        _fastestBridgeTrafficRecord!.timestamp.isBefore(bridgeTrafficRecordStartTime)) {
      logger.info('updating fastest bridge traffic record ...');
      logger.info('reason : ${addedFastestRecord ? 'faster record added' : 'current fastest record expired or null'}');

      BridgeTrafficRecord? fastestRecord = addedFastestRecord ? fastestRecordAdded : null;
      if (fastestRecord == null) {
        final recorders = bridgeTrafficRecorders.values.toList();
        for (final recorder in recorders) {
          final lastRecordTime = recorder.lastRecordTime;
          if (lastRecordTime == null || lastRecordTime.isBefore(bridgeTrafficRecordStartTime)) {
            continue;
          }

          final fastest = recorder.getFastestRecord(
            startTime: bridgeTrafficRecordStartTime,
          );
          if (fastest == null) continue;
          if (fastestRecord == null || fastest.fasterTraffic.isFasterThan(fastestRecord.fasterTraffic)) {
            fastestRecord = fastest;
          }
        }
      }

      if (fastestRecord == null) {
        logger.info('no valid bridge traffic record found for fastest record, skipping update.');
      } else {
        logger.info(
          'fastest bridge traffic record updated. speed: ${TrafficFormatter.formatSpeed(fastestRecord.fasterTraffic.speedBytesPerSecond)}',
        );
        _fastestBridgeTrafficRecord = fastestRecord;
      }
    }
  }

  Future<BridgeTCP?> _startTcpBridge({
    required int bridgeId,
    required String pairingCode,
    required int hostPort,
    required Address remoteAddress,
  }) async {
    logger.info('creating tcp data bridge with host port $hostPort ...');

    try {
      // connect to local game server
      logger.info('connecting to local game server ...');
      final toLocalGame = await Socket.connect(InternetAddress.loopbackIPv4, localGamePort);
      logger.info('connected to ${toLocalGame.remoteAddressFF.format()}');

      // connect to host data socket
      logger.info('connecting to relay host data socket ...');
      final hostDataSocket = await Socket.connect(region.address, hostPort);
      logger.info('connected to ${hostDataSocket.remoteAddressFF.format()}');

      // create bridge
      logger.info('creating tcp bridge with id $bridgeId ...');
      final bridge = BridgeTCP(
        id: bridgeId,
        hostSocket: hostDataSocket,
        gameSocket: toLocalGame,
        remoteAddress: remoteAddress,
        onEnd: _onBridgeEnd,
      );
      _onBridgeCreated(bridge);

      // start bridge
      await bridge.start(pairingCode, bridgeVerificationDuration);
      logger.info('data bridge created and started.');
      return bridge;
    } catch (e, stt) {
      logger.error('exception while creating data bridge', e, stt);
      return null;
    } finally {
      _stateStreamController.add(0);
    }
  }

  Future<BridgeUDP?> _startUdpBridge({
    required int bridgeId,
    required String pairingCode,
    required int hostPort,
    required Address remoteAddress,
  }) async {
    logger.info('creating udp bridge with host port $hostPort ...');

    try {
      // resolve ip
      final relayIp = await BridgeUDP.resolveRelayHost(region.address);
      if (relayIp == null) {
        logger.error('failed to resolve relay host ${region.address}, cannot create udp bridge');
        return null;
      }
      logger.info('resolved relay host ${region.address} to ip ${relayIp}');

      // local
      logger.info('binding local game data socket ...');
      final gameDataSocket = await RawDatagramSocket.bind(InternetAddress.loopbackIPv4, 0);
      logger.info('local game data socket bound to ${gameDataSocket.formatAddress()}');

      // host
      logger.info('binding relay host data socket ...');
      final hostDataSocket = await RawDatagramSocket.bind(InternetAddress.anyIPv4, 0);
      logger.info('relay host data socket bound to ${hostDataSocket.formatAddress()}');

      // create and start
      logger.info('creating udp bridge with id $bridgeId ...');
      final bridge = BridgeUDP(
        id: bridgeId,
        relayIp: relayIp,
        remoteAddress: remoteAddress,

        hostSocket: hostDataSocket,
        hostPort: hostPort,

        gamePort: localGamePort,
        gameSocket: gameDataSocket,

        onEnd: _onBridgeEnd,
      );
      _onBridgeCreated(bridge);
      await bridge.start(pairingCode, bridgeVerificationDuration);
      logger.info('udp bridge created and started.');

      return bridge;
    } catch (e, stt) {
      logger.error('exception while creating udp bridge', e, stt);
      return null;
    } finally {
      _stateStreamController.add(0);
    }
  }

  Future<void> tryStopBridge(int bridgeId, bool banHostAlso) async {
    final localBridge = bridges.firstWhereOrNull((b) => b.id == bridgeId);

    await _sendControlMessage(
      H2RTunnelControlMessage(
        tunnelBridgeStop: TunnelBridgeStopPayload(
          bridgeId: bridgeId,
          banHostAlso: banHostAlso,
        ),
      ),
    );
  }

  void _onBridgeCreated(Bridge bridge) {
    bridges.add(bridge);
    logger.info('bridge ${bridge.id} (${bridge.runtimeType}) added, total bridges: ${bridges.length}');

    final ip = bridge.remoteAddress.host;

    if (ip == '127.0.0.1') {
      logger.info('remote address is localhost, skipping ip info cache');
      return;
    }

    if (ipInfoCaches.containsKey(ip)) {
      logger.info('ip info already cached for ip $ip, skipping new cache');
      return;
    }

    logger.info('creating new ip info cache for ip $ip ...');
    final cache = IpInfoCache();
    ipInfoCaches[ip] = cache;
    _stateStreamController.add(0);

    FastForwardClientCore.api.tryGetIpInfo(ip).then((info) {
      cache.data = info;
      cache.loading = false;
      logger.info('ip info cache updated for ip $ip, now has data: ${cache.data != null}');
      _stateStreamController.add(0);
    });
  }

  void _onBridgeEnd(Bridge bridge, [(Object, StackTrace)? error]) {
    final removed = bridges.remove(bridge);
    logger.warning('bridge ${bridge.id} (${bridge.runtimeType}) ended. total bridges: ${bridges.length}');
    if (!removed) {
      logger.warning('this bridge was already removed from bridge list, maybe by another end event?');
    }

    if (error != null) {
      logger.warning('this bridge ended with error: ${error.$1}, ${error.$2}');
    }

    _stateStreamController.add(0);
  }
}
