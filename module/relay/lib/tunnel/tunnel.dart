import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:ff_common/logging/logger.dart';
import 'package:ff_common/proto/address.pb.dart';
import 'package:ff_common/proto/message_h2r.pb.dart';
import 'package:ff_common/proto/message_r2h.pb.dart';
import 'package:ff_common/proto/tunnel.pb.dart';
import 'package:ff_common/time/time.dart';
import 'package:ff_common/traffic/counter.dart';
import 'package:ff_common/tunnel/security_config.dart';
import 'package:ff_common/util/address.dart';
import 'package:ff_common/util/internet_address.dart';
import 'package:ff_common/util/iterable.dart';
import 'package:ff_common/util/protobuf_manager.dart';
import 'package:ff_common/util/socket.dart';
import 'package:ff_relay/tunnel/bridge.dart';
import 'package:ff_relay/tunnel/udp/bridge.dart';
import 'package:ff_relay/tunnel/control_socket.dart';
import 'package:ff_relay/tunnel/tcp/pending_guest.dart';
import 'package:ff_relay/tunnel/traffic_record_manager.dart';
import 'package:ff_relay/tunnel/udp/bridge_map.dart';
import 'package:ff_relay/tunnel/udp/pending_guest.dart';
import 'package:fixnum/fixnum.dart';
import 'package:uuid/uuid.dart';

import 'tcp/bridge.dart';

class Tunnel {
  // region Fields, Constructor

  static const hostDataChannelWaitDuration = Duration(seconds: 12);
  static const hostDataChannelVerificationWaitDuration = Duration(seconds: 8);
  static const maxHostSocketWaitCount = 10;
  static const maxGuestSocketWaitCount = 25;
  late final logger = Logger('tunnel-${id}', 120, 1);

  final int createTime = FastForwardTime.nowMs();
  final String key;
  final int id;
  final String password;
  final String hostAddress;
  final int controlPort, hostPort, guestPort;
  final List<ProtocolType> protocolTypes;

  InternetAddress get tcpSocketAddress => InternetAddress.anyIPv4;

  InternetAddress get udpSocketAddress => InternetAddress.anyIPv4;

  final String callbackAddress, callbackToken;
  final String? customData;

  final Future<void> Function(Tunnel) onStopped;

  TunnelSecurityConfig securityConfig;
  final trafficManager = TunnelTrafficRecordManager();

  Timer? _secondTimer;

  TunnelEndData? _endData;

  TunnelEndData? get endData => _endData;

  // control server
  ServerSocket? _controlServer;
  ControlSocketWrapper? _controlSocket;
  final controlSocketVerificationDuration = const Duration(seconds: 4);
  final TrafficCounter relayToHostTrafficCounter = TrafficCounter(), hostToRelayTrafficCounter = TrafficCounter();
  Timer? _controlSocketReconnectWaitTimer;

  // common bridge
  int _bridgeCounter = 0;
  final Map<int, String> _bridgeIdToGuestRemoteAddress = {};
  final List<TunnelBridge> _inactiveBridges = [];

  // tcp bridging
  ServerSocket? _hostServer, _guestServer;
  int _tcpWaitingHosts = 0;
  final Map<String, PendingGuestSocketWrapperTCP> _pendingGuestSockets = {};
  final List<TunnelBridgeTCP> _tcpBridges = [];

  // udp bridging
  RawDatagramSocket? _hostDatagramSocket, _guestDatagramSocket;
  final Map<String, TunnelPendingGuestWrapperUDP> _udpPendingGuests = {};
  final _udpBridges = UdpBridgeMap();
  static const udpBridgeWaitDuration = Duration(seconds: 12);
  static const udpBridgeIdleTimeout = Duration(seconds: 40);

  // utils
  final List<Timer> _temporaryTimers = [];

  Tunnel({
    this.customData,
    required this.hostAddress,
    required this.key,
    required this.id,
    required this.password,
    required this.callbackAddress,
    required this.callbackToken,
    required this.controlPort,
    required this.hostPort,
    required this.securityConfig,
    required this.guestPort,
    required this.onStopped,
    this.protocolTypes = const [ProtocolType.TCP, ProtocolType.UDP],
  }) {
    if (protocolTypes.isEmpty) {
      throw ArgumentError('protocolTypes cannot be empty');
    }

    if (controlPort == hostPort || controlPort == guestPort || hostPort == guestPort) {
      throw ArgumentError('port conflict: controlPort, hostPort, guestPort must be different');
    }

    logger.info(
      'created tunnel with controlPort: $controlPort, hostPort: $hostPort, guestPort: $guestPort, protocols: ${protocolTypes.map((p) => p.name).join(', ')}',
    );
    logger.info('security config ${securityConfig.summary()}');
    // logger.info('tunnel pw : $password');
  }

  // endregion

  // utility
  List<int> get publicPorts => [controlPort, hostPort, guestPort];

  // region Lifecycle

  Future<bool> start() async {
    logger.info('starting tunnel ${id} ...');

    final serversStarted = await _startServers();
    if (!serversStarted) {
      logger.error('failed to start servers for tunnel ${id}');
      await stop(reason: 'FAILED_TO_START_SERVERS');
      return false;
    }

    _secondTimer?.cancel();
    _secondTimer = Timer.periodic(const Duration(seconds: 1), _onSecondTimer);

    logger.info('tunnel ${id} started successfully');
    return true;
  }

  Future<bool> _startServers() async {
    logger.info('starting servers');

    // host control server
    final controlServer = _controlServer = await ServerSocket.bind(tcpSocketAddress, controlPort);
    controlServer.listen(
      _onControlSocketConnect,
      onDone: () => _onServerDone(controlServer),
      onError: (e, stt) => _onServerError(controlServer, e, stt),
    );
    logger.info('control server listening on port $controlPort');

    if (protocolTypes.contains(ProtocolType.TCP)) {
      final tcpServerStarted = await _startTcpDataServers();
      if (!tcpServerStarted) {
        logger.error('failed to start tcp data servers. stopping tunnel.');
        return false;
      }
    }

    if (protocolTypes.contains(ProtocolType.UDP)) {
      final udpServerStarted = await _startUdpDataServers();
      if (!udpServerStarted) {
        logger.error('failed to start udp data servers. stopping tunnel.');
        return false;
      }
    }

    return true;
  }

  Future<bool> _startTcpDataServers() async {
    try {
      // host data server (TCP)
      final hostServer = _hostServer = await ServerSocket.bind(tcpSocketAddress, hostPort);
      hostServer.listen(
        _tcpOnHostSocketConnect,
        onDone: () => _onServerDone(hostServer),
        onError: (e, stt) => _onServerError(hostServer, e, stt),
      );
      logger.info('tcp host server listening on port $hostPort');

      // guest data server (TCP)
      final guestServer = _guestServer = await ServerSocket.bind(tcpSocketAddress, guestPort);
      guestServer.listen(
        _tcpOnGuestSocketConnect,
        onDone: () => _onServerDone(guestServer),
        onError: (e, stt) => _onServerError(guestServer, e, stt),
      );
      logger.info('tcp guest server listening on port $guestPort');
      return true;
    } catch (e, stt) {
      logger.error('failed to start tcp data servers', e, stt);
      return false;
    }
  }

  Future<bool> _startUdpDataServers() async {
    try {
      // host data socket (UDP)
      final hostDatagramSocket = _hostDatagramSocket = await RawDatagramSocket.bind(udpSocketAddress, hostPort);
      hostDatagramSocket.listen(_udpOnHostEvent);
      logger.info('udp data server listening on port $hostPort');

      // guest data socket (UDP)
      final guestDatagramSocket = _guestDatagramSocket = await RawDatagramSocket.bind(udpSocketAddress, guestPort);
      guestDatagramSocket.listen(_udpOnGuestEvent);
      logger.info('udp guest server listening on port $guestPort');
      return true;
    } catch (e, stt) {
      logger.error('failed to start udp data servers', e, stt);
      return false;
    }
  }

  void _onSecondTimer(Timer _) {
    // sync
    _udpCleanUpExpiredBridges();
    _trySendTunnelStatusSync();
  }

  Future<TunnelInfo?> stop({
    required String reason,
    bool invokeOnStoppedCallback = true,
  }) async {
    logger.info('stopping tunnel ${id} with reason $reason ...');

    if (_endData != null) {
      logger.warning('tunnel ${id} is already stopping or stopped. ignoring duplicate stop call.');
      return null;
    }

    final now = FastForwardTime.nowMs();
    final end = _endData = TunnelEndData(
      timestamp: Int64(now),
      reason: reason,
      disposing: true,
    );
    await _trySendTunnelStatusSync();
    await _dispose(() async {
      end.disposing = false;
      await _trySendTunnelStatusSync();
      logger.info('sent final tunnel status sync after dispose operations');
      await Future.delayed(const Duration(seconds: 3));
    });
    if (invokeOnStoppedCallback) {
      await onStopped(this);
    }
    return asInfo();
  }

  Future _dispose(Future Function() beforeDestroyControlChannel) async {
    try {
      logger.info('disposing ...');

      // stop timers
      for (var t in _temporaryTimers) {
        t.cancel();
      }

      // close servers (TCP)
      await _hostServer?.close();
      await _guestServer?.close();
      await _controlServer?.close();

      // close datagram sockets (UDP)
      _hostDatagramSocket?.close();
      _guestDatagramSocket?.close();
      _udpPendingGuests.clear();

      // stop traffic counters
      relayToHostTrafficCounter.stop();
      hostToRelayTrafficCounter.stop();

      // close bridges and pending guests
      for (var b in _tcpBridges.toList()) {
        await b.exit(BridgeExitReason.TUNNEL_CLOSED);
      }
      for (var b in _udpBridges.allBridges.toList()) {
        await b.exit(BridgeExitReason.TUNNEL_CLOSED);
      }
      for (var g in _pendingGuestSockets.values) {
        g.socket.destroy();
      }

      // send last data
      await beforeDestroyControlChannel();

      // close control socket
      _controlSocketReconnectWaitTimer?.cancel();
      _secondTimer?.cancel();
      _controlSocket?.destroy();
      _controlSocket = null;
    } catch (e, stt) {
      logger.error('exception during tunnel dispose', e, stt);
    }
  }

  // endregion

  Future<TunnelStatusSnapshot?> _trySendTunnelStatusSync() async {
    if (_controlSocket == null) return null;
    final status = statusSnapshot();
    await _sendControlMessage(R2HControlMessage(tunnelStatusSync: TunnelStatusSyncPayload(status: status)));
    return status;
  }

  // region Common Server Callbacks

  void _onServerDone(ServerSocket server) {
    logger.warning('server on port ${server.port} is done.');
  }

  void _onServerError(ServerSocket server, Object error, StackTrace stackTrace) {
    logger.error('server on port ${server.port} encountered an error: $error\n$stackTrace');
  }

  // endregion

  // region Control Socket

  void _onControlSocketConnect(Socket controlSocket) async {
    // connect
    logger.info('incoming control socket connection from ${controlSocket.formatRemoteAddress()}');
    final connectTime = FastForwardTime.nowMs();
    final protobuf = ProtobufManager();

    // check if already have a control socket
    if (_controlSocket != null) {
      logger.warning('control socket already connected. ignoring new connection and closing it.');
      controlSocket.destroy();
      return;
    }

    // prepare to listen and verify control socket
    final controlSocketStream = controlSocket.asBroadcastStream();
    final verificationCompleter = Completer<H2RControlSocketVerifyPacket?>();
    final verificationPacketSub = controlSocketStream.listen((data) {
      final trimmedPacket = protobuf.receivePacket(data);
      if (trimmedPacket == null) return;

      if (verificationCompleter.isCompleted) {
        return;
      }

      try {
        final verificationPacket = H2RControlSocketVerifyPacket.fromBuffer(trimmedPacket);
        verificationCompleter.complete(verificationPacket);
      } catch (e, stt) {
        logger.warning('received non-verification packet during control socket verification. ignoring packets from now on.');
        logger.warning('error: $e\n$stt');
        verificationCompleter.complete(null);
      }
    });

    // wait for verification packet with timeout
    final verificationPacket = await verificationCompleter.future.timeout(
      controlSocketVerificationDuration,
      onTimeout: () {
        logger.warning('control socket verification timed out.');
        return null;
      },
    );
    await verificationPacketSub.cancel();

    // on fail
    if (verificationPacket == null || verificationPacket.password != password) {
      logger.warning('control socket verification failed. closing control socket.');
      controlSocket.destroy();
      return;
    }

    // on success
    logger.info('control socket verification successful. client: ${verificationPacket.client}');
    protobuf.addPacket(
      controlSocket,
      R2HControlSocketVerifiedPayload(
        hostPort: hostPort,
        guestPort: guestPort,
        controlPort: controlPort,
        securityConfig: securityConfig,
      ).writeToBuffer(),
    );
    await controlSocket.flush();

    // set control socket
    _controlSocket?.destroy();
    _controlSocket = ControlSocketWrapper(
      socket: controlSocket,
      dataStream: controlSocketStream,
      connectTime: connectTime,
      protobuf: protobuf,
      startTime: FastForwardTime.nowMs(),
      onData: _onControlSocketMessage,
      onDone: _onControlSocketDone,
    );
    await _trySendTunnelStatusSync();
  }

  void _onControlSocketMessage(ControlSocketWrapper socket, Uint8List data) {
    // check if the message is from the current control socket
    final currentControlSocket = _controlSocket;
    if (currentControlSocket == null || currentControlSocket != socket) {
      logger.warning('received control message from unexpected socket. ignoring.');
      return;
    }

    final bytes = data.length;
    hostToRelayTrafficCounter.record(bytes);
    trafficManager.recordHostToRelay(bytes);

    final trimmedPacket = socket.protobuf.receivePacket(data);
    if (trimmedPacket == null) {
      return;
    }

    final message = _tryParseControlMessage(trimmedPacket);
    if (message == null) {
      logger.warning('received malformed control message. ignoring.');
      return;
    }

    if (message.password != password) {
      logger.warning('received control message with invalid password. ignoring.');
      return;
    }

    _handleVerifiedControlMessagePayload(message);
  }

  void _handleVerifiedControlMessagePayload(H2RTunnelControlMessage message) async {
    final whichPayload = message.whichPayload();
    logger.info('handling control message from host : ${whichPayload}');

    switch (whichPayload) {
      // sec
      case H2RTunnelControlMessage_Payload.tunnelSecurityConfigUpdate:
        final newConfig = message.tunnelSecurityConfigUpdate.config;
        await _updateSecurityConfig(newConfig, message.tunnelSecurityConfigUpdate.key);
        break;

      // stop
      case H2RTunnelControlMessage_Payload.tunnelStop:
        stop(reason: 'STOP_COMMAND_FROM_HOST');
        break;

      // stop bridge
      case H2RTunnelControlMessage_Payload.tunnelBridgeStop:
        final bridgeId = message.tunnelBridgeStop.bridgeId;
        final banHostAlso = message.tunnelBridgeStop.banHostAlso;
        final bridge = getBridgeById(bridgeId);
        if (bridge == null) {
          logger.warning('received stop command for non-existing bridge $bridgeId. ignoring.');
          return;
        }

        if (banHostAlso) {
          final clone = securityConfig.cloneInstance();
          final guestRemoteAddressHost = _bridgeIdToGuestRemoteAddress[bridgeId];
          if (guestRemoteAddressHost != null) {
            if (clone.blacklist.contains(guestRemoteAddressHost)) {
              logger.info('host $guestRemoteAddressHost is already in blacklist. no need to add again.');
            } else {
              logger.info('added host $guestRemoteAddressHost to blacklist as part of banning host for bridge $bridgeId');
              await _updateSecurityConfig(clone);
            }
          }
        }

        if (bridge.exitData != null) {
          logger.warning('bridge $bridgeId is already exited with reason ${bridge.exitData!.reason}. ignoring duplicate stop command.');
          return;
        }
        await bridge.exit(BridgeExitReason.HOST_MANUAL);
        break;

      // u
      default:
        logger.warning('unknown control message type: ${message.whichPayload()}. ignoring.');
        break;
    }
  }

  void _onControlSocketDone(ControlSocketWrapper socket, [(Object error, StackTrace stackTrace)? error]) async {
    if (socket != _controlSocket) {
      logger.warning('unexpected control socket disconnected (not the current one). ignoring.');
      return;
    }
    _controlSocket = null;
    logger.warning('control socket disconnected');
    if (error != null) {
      logger.error('disconnected with error', error.$1, error.$2);
    }
    try {
      await socket.destroy();
    } catch (e, stt) {
      logger.warning('exception while destroying control socket after disconnection');
      logger.warning('error: $e\n$stt');
    }

    logger.info('waiting for new control socket or stop tunnel');
    _controlSocketReconnectWaitTimer?.cancel();
    _controlSocketReconnectWaitTimer = Timer(Duration(seconds: 10), () {
      if (_endData != null) {
        return;
      }

      if (_controlSocket != null) {
        return;
      }

      logger.warning('control socket not reconnected within wait duration. stopping tunnel.');
      stop(reason: 'CONTROL_SOCKET_DISCONNECTED');
    });
  }

  Future<int?> _sendControlMessage(R2HControlMessage message) async {
    final controlSocket = _controlSocket;
    if (controlSocket == null) {
      logger.warning('no control socket connected. cannot send control message.');
      return null;
    }

    try {
      final len = await controlSocket.sendMessage(message.writeToBuffer());

      relayToHostTrafficCounter.record(len);
      trafficManager.recordRelayToHost(len);
      await controlSocket.socket.flush();
      return len;
    } catch (e, stt) {
      logger.error('exception while sending control message', e, stt);
      return null;
    }
  }

  H2RTunnelControlMessage? _tryParseControlMessage(Uint8List data) {
    try {
      return H2RTunnelControlMessage.fromBuffer(data);
    } catch (e, stt) {
      logger.error('exception while parsing control message : $e\n$stt');
      return null;
    }
  }

  // endregion

  // region common bridge

  bool get hasActiveBridges => _tcpBridges.any((b) => b.isActive) || _udpBridges.allBridges.isNotEmpty;

  int _newBridgeId(String guestRemoteAddressHost) {
    final newId = _bridgeCounter++;
    _bridgeIdToGuestRemoteAddress[newId] = guestRemoteAddressHost;
    return newId;
  }

  TunnelBridge? getBridgeById(int bridgeId) {
    final tcpBridge = _tcpBridges.firstWhereOrNull((b) => b.id == bridgeId && b.isActive);
    if (tcpBridge != null) return tcpBridge;

    final udpBridge = _udpBridges.allBridges.firstWhereOrNull((b) => b.id == bridgeId && b.isActive);
    if (udpBridge != null) return udpBridge;

    final inactive = _inactiveBridges.firstWhereOrNull((b) => b.id == bridgeId);
    if (inactive != null) return inactive;
    return null;
  }

  // endregion

  // region tcp bridge

  void _tcpOnHostSocketConnect(Socket hostSocket) async {
    logger.info('incoming tcp host connection from ${hostSocket.formatRemoteAddress()}');

    final currentControlSocket = _controlSocket;
    if (currentControlSocket == null) {
      logger.warning('no valid control socket. rejecting host connection.');
      hostSocket.destroy();
      return;
    }

    if (currentControlSocket.socket.remoteAddress.host != hostSocket.remoteAddress.host) {
      logger.warning('host socket remote address does not match control socket remote address. rejecting host connection.');
      logger.warning('control socket : ${currentControlSocket.socket.formatRemoteAddress()}');
      logger.warning('host socket : ${hostSocket.formatRemoteAddress()}');
      hostSocket.destroy();
      return;
    }

    _tcpWaitHostSocketVerification(hostSocket);
  }

  void _tcpWaitHostSocketVerification(Socket hostSocket) {
    if (_tcpWaitingHosts >= maxHostSocketWaitCount) {
      logger.warning('too many waiting host sockets ($_tcpWaitingHosts). rejecting new host connection.');
      hostSocket.destroy();
      return;
    }

    _tcpWaitingHosts += 1;
    logger.info('waiting for tcp host socket verification ...');

    //
    final connectTime = FastForwardTime.nowMs();
    final hostStream = hostSocket.asBroadcastStream();
    final protoManager = ProtobufManager();

    // state
    bool? verified = null;

    // listen
    final verificationSub = hostStream.listen((data) async {
      if (verified != null) {
        // if already verified or failed, ignore any further packets for verification
        return;
      }

      // handle with protobuf
      final trimmedPacket = protoManager.receivePacket(data);
      if (trimmedPacket == null) return;

      H2RHostSocketVerifyPacket verificationPacket;

      try {
        verificationPacket = H2RHostSocketVerifyPacket.fromBuffer(trimmedPacket);
      } catch (e) {
        logger.warning('received non-verification packet during host socket verification. ignoring packets from now on.');
        _tcpWaitingHosts -= 1;
        verified = false;
        return;
      }

      if (verificationPacket.protocolType != ProtocolType.TCP) {
        logger.warning('received host verification packet with non-TCP protocol on TCP socket. rejecting.');
        _tcpWaitingHosts -= 1;
        verified = false;
        return;
      }

      // find pending guest socket with pairing code
      final pendingGuestSocket = _pendingGuestSockets.remove(verificationPacket.paringCode);
      if (pendingGuestSocket == null) {
        logger.warning('received host socket verification packet with invalid pairing code. ignoring packets from now on.');
        logger.warning('pairing code : ${verificationPacket.paringCode} ( ${_pendingGuestSockets.length} pending guest sockets )');
        _tcpWaitingHosts -= 1;
        verified = false;
        return;
      }

      if (pendingGuestSocket.bridgeId != verificationPacket.bridgeId) {
        logger.warning('received host socket verification packet with mismatched bridge id. rejecting.');
        logger.warning(
          'packet bridge id : ${verificationPacket.bridgeId}, pending guest socket bridge id : ${pendingGuestSocket.bridgeId}',
        );
        _tcpWaitingHosts -= 1;
        verified = false;
        return;
      }

      if (pendingGuestSocket.isDoneEarly) {
        logger.warning('found pending guest socket but it is already done, rejecting host connection.');
        _tcpWaitingHosts -= 1;
        verified = false;
        return;
      }

      // verification successful
      verified = true;
      _tcpWaitingHosts -= 1;
      final bridgeId = pendingGuestSocket.bridgeId;
      logger.info('host socket verification successful for pairing code ${verificationPacket.paringCode}.');

      // send verification response
      logger.info('sending host socket verification response for bridge $bridgeId');
      protoManager.addPacket(hostSocket, R2HHostSocketVerifiedPacket(bridgeId: bridgeId).writeToBuffer());
      await hostSocket.flush();

      // prepare bridge
      logger.info('starting new bridge with id ${bridgeId}');
      logger.info('guest socket has ${pendingGuestSocket.bufferedDataLength} bytes of buffered data');
      final bridge = TunnelBridgeTCP.start(
        id: bridgeId,

        host: hostSocket,
        hostStream: hostStream,

        guestStream: pendingGuestSocket.dataStream,
        guestConnectTime: pendingGuestSocket.connectTime,
        guest: pendingGuestSocket.socket,
        initialGuestBufferedData: pendingGuestSocket.consumeBufferedData(),

        onExit: _tcpOnBridgeExit,
        onGuestToHostSpeedUpdate: (tc, addBytes) => trafficManager.recordBridgeGuestToHost(bridgeId, addBytes),
        onHostToGuestSpeedUpdate: (tc, addBytes) => trafficManager.recordBridgeHostToGuest(bridgeId, addBytes),
      );
      _tcpBridges.add(bridge);
      trafficManager.recordBridgeStart(bridgeId, connectTime, pendingGuestSocket.socket.remoteAddressFF);
      logger.info('bridge $bridgeId started successfully.');

      // sync
      await _trySendTunnelStatusSync();
    });

    // start timer
    _startTemporaryTimer(hostDataChannelVerificationWaitDuration, () {
      if (verified == true) {
        return;
      }

      logger.warning('host socket verification timeout. rejecting host connection.');
      logger.warning('verified : ${verified ?? '-'} ( waited for ${hostDataChannelVerificationWaitDuration.inSeconds}s )');
      verificationSub.cancel();
      hostSocket.destroy();
    });
  }

  void _tcpOnGuestSocketConnect(Socket guestSocket) async {
    final remoteAddress = guestSocket.remoteAddressFF;
    logger.info('incoming tcp guest socket connection from ${remoteAddress.format()}');

    // check security config
    final securityViolation = _checkGuestSocketSecurityConfig(guestSocket);
    if (securityViolation != null) {
      logger.info('guest socket failed security config check. rejecting connection.');
      guestSocket.destroy();
      _sendControlMessage(
        R2HControlMessage(
          newConnectionRejected: NewConnectionRejectedPayload(
            reason: securityViolation,
            remoteAddress: remoteAddress,
            timestamp: FastForwardTime.nowMs64(),
          ),
        ),
      );
      return;
    }

    // check current control socket
    final currentControlSocket = _controlSocket;
    if (currentControlSocket == null) {
      logger.info('no valid control socket. rejecting connection.');
      guestSocket.destroy();
      return;
    }

    // check pending guest socket count
    if (_pendingGuestSockets.length >= maxGuestSocketWaitCount) {
      logger.warning('too many pending guest sockets (${_pendingGuestSockets.length}). rejecting new guest connection.');
      guestSocket.destroy();
      return;
    }

    // initiate pending guest socket
    final connectTime = FastForwardTime.nowMs();
    final guestSocketDataStream = guestSocket.asBroadcastStream();
    final bridgeId = _newBridgeId(remoteAddress.host);
    final pairingCode = 'ff_pair_${Uuid().v4()}-${Uuid().v4()}';
    final pending = _pendingGuestSockets[pairingCode] = PendingGuestSocketWrapperTCP(
      bridgeId: bridgeId,
      pairingCode: pairingCode,
      connectTime: connectTime,
      socket: guestSocket,
      dataStream: guestSocketDataStream,
    );

    // start timeout timer
    _startTemporaryTimer(hostDataChannelWaitDuration, () {
      final removed = _pendingGuestSockets.remove(pairingCode);
      if (removed == null) {
        return;
      }

      logger.warning('guest socket from ${removed.socket.remoteAddressFF.format()} timed out waiting for host connection.');
      removed.socket.destroy();
    });

    // notify control socket about new guest socket
    _sendControlMessage(
      R2HControlMessage(
        newGuestSocket: NewGuestSocketPayload(
          bridgeId: pending.bridgeId,
          pairingCode: pairingCode,
          protocolType: ProtocolType.TCP,
          remoteAddress: remoteAddress,
        ),
      ),
    );
  }

  void _tcpOnBridgeExit(TunnelBridgeTCP bridge) {
    final now = FastForwardTime.nowMs();

    // reason is in its field
    logger.info('tcp bridge ${bridge.id} exited with reason ${bridge.exitData?.reason}');
    trafficManager.recordBridgeEnd(bridge.id, now);

    _tcpBridges.remove(bridge);
    _inactiveBridges.add(bridge);
    _trySendTunnelStatusSync();
  }

  // endregion

  // region udp bridge

  void _udpOnHostEvent(RawSocketEvent event) {
    if (_hostDatagramSocket == null) return;
    if (event != RawSocketEvent.read) return;

    final datagram = _hostDatagramSocket!.receive();
    if (datagram == null) return;

    final data = datagram.data;
    hostToRelayTrafficCounter.record(data.length);
    trafficManager.recordHostToRelay(data.length);

    final activeBridge = _udpBridges.getByHostAddress(datagram.address, datagram.port);
    if (activeBridge != null) {
      activeBridge.touch();
      _guestDatagramSocket?.send(data, activeBridge.guestAddress, activeBridge.guestPort);
      activeBridge.hostToGuestCounter.record(data.length);
      trafficManager.recordBridgeHostToGuest(activeBridge.id, data.length);
      return;
    }

    H2RHostSocketVerifyPacket verifyPacket;
    try {
      verifyPacket = H2RHostSocketVerifyPacket.fromBuffer(data);
    } catch (_) {
      logger.warning('received non-verification UDP packet from host ${datagram.address}:${datagram.port} before pairing. dropping.');
      return;
    }

    if (verifyPacket.protocolType != ProtocolType.UDP) {
      logger.warning('received host verification UDP packet with non-UDP protocol. dropping.');
      return;
    }

    final pendingGuest = _udpPendingGuests.remove(verifyPacket.paringCode);
    if (pendingGuest == null) {
      logger.warning('received UDP host verify packet with invalid pairing code: ${verifyPacket.paringCode}');
      return;
    }

    if (pendingGuest.bridgeId != verifyPacket.bridgeId) {
      logger.warning(
        'received UDP host verify packet with mismatched bridge id. packet bridge id: ${verifyPacket.bridgeId}, pending guest bridge id: ${pendingGuest.bridgeId}',
      );
      return;
    }

    final bridgeId = pendingGuest.bridgeId;
    final udpBridge = TunnelBridgeUDP(
      id: bridgeId,
      startTime: FastForwardTime.nowMs(),
      hostAddress: datagram.address,
      hostPort: datagram.port,
      guestAddress: pendingGuest.address,
      guestPort: pendingGuest.port,
      onGuestToHostSpeedUpdate: (tc, addBytes) => trafficManager.recordBridgeGuestToHost(bridgeId, addBytes),
      onHostToGuestSpeedUpdate: (tc, addBytes) => trafficManager.recordBridgeHostToGuest(bridgeId, addBytes),
    );
    _udpBridges.add(udpBridge);
    _hostDatagramSocket!.send(
      R2HHostSocketVerifiedPacket(bridgeId: bridgeId).writeToBuffer(),
      datagram.address,
      datagram.port,
    );

    trafficManager.recordBridgeStart(bridgeId, pendingGuest.connectTimeMs, pendingGuest.address.asAddress());

    for (final guestData in pendingGuest.bufferedData) {
      _hostDatagramSocket!.send(guestData, datagram.address, datagram.port);
      relayToHostTrafficCounter.record(guestData.length);
      trafficManager.recordRelayToHost(guestData.length);
      trafficManager.recordBridgeGuestToHost(bridgeId, guestData.length);
    }

    logger.info(
      'UDP bridge $bridgeId paired successfully with host ${datagram.address.address}:${datagram.port} and guest ${pendingGuest.address.address}:${pendingGuest.port}.',
    );
    _trySendTunnelStatusSync();
  }

  void _udpOnGuestEvent(RawSocketEvent event) {
    if (_guestDatagramSocket == null) return;
    if (event != RawSocketEvent.read) return;

    final datagram = _guestDatagramSocket!.receive();
    if (datagram == null) return;

    final data = datagram.data;
    final address = datagram.address;

    final activeBridge = _udpBridges.getByGuestAddress(address, datagram.port);
    if (activeBridge != null) {
      activeBridge.touch();
      _hostDatagramSocket?.send(data, activeBridge.hostAddress, activeBridge.hostPort);
      activeBridge.guestToHostCounter.record(data.length);
      trafficManager.recordRelayToHost(data.length);
      trafficManager.recordBridgeGuestToHost(activeBridge.id, data.length);
      return;
    }

    var pendingGuest = _udpPendingGuests.values.firstWhereOrNull(
      (p) => p.address.address == address.address && p.port == datagram.port,
    );

    if (pendingGuest == null) {
      if (_udpPendingGuests.length >= maxGuestSocketWaitCount) {
        logger.warning('too many pending UDP guest sockets (${_udpPendingGuests.length}). dropping datagram.');
        return;
      }

      final pairingCode = 'ff_udp_pair_${Uuid().v4()}';
      final bridgeId = _newBridgeId(address.address);
      pendingGuest = TunnelPendingGuestWrapperUDP(
        bridgeId: bridgeId,
        pairingCode: pairingCode,
        connectTimeMs: FastForwardTime.nowMs(),
        address: address,
        port: datagram.port,
      );
      _udpPendingGuests[pairingCode] = pendingGuest;

      _startTemporaryTimer(udpBridgeWaitDuration, () {
        final removed = _udpPendingGuests.remove(pairingCode);
        if (removed != null) {
          logger.warning('pending UDP guest endpoint ${removed.address}:${removed.port} timed out waiting for host connection.');
        }
      });

      _sendControlMessage(
        R2HControlMessage(
          newGuestSocket: NewGuestSocketPayload(
            bridgeId: pendingGuest.bridgeId,
            pairingCode: pairingCode,
            protocolType: ProtocolType.UDP,
            remoteAddress: Address(host: address.address, port: datagram.port),
          ),
        ),
      );
    }

    pendingGuest.touch();
    pendingGuest.bufferedData.add(data);
  }

  int _udpCleanUpExpiredBridges() {
    final now = FastForwardTime.nowMs();
    final expiredPendingCodes = _udpPendingGuests.entries
        .where((e) => DateTime.now().difference(e.value.lastActivityAt) > udpBridgeIdleTimeout)
        .map((e) => e.key)
        .toList();
    for (final code in expiredPendingCodes) {
      _udpPendingGuests.remove(code);
    }

    final expiredBridges = _udpBridges.allBridges.where((e) => DateTime.now().difference(e.lastActivityAt) > udpBridgeIdleTimeout).toList();
    for (final bridge in expiredBridges) {
      _stopUdpBridge(bridge, BridgeExitReason.UDP_IDLE_TIMEOUT, now);
    }

    return expiredPendingCodes.length + expiredBridges.length;
  }

  Future<void> _stopUdpBridge(TunnelBridgeUDP bridge, BridgeExitReason reason, int now) async {
    if (bridge.exitData == null) {
      await bridge.exit(BridgeExitReason.GUEST_DISCONNECTED);
    }
    if (!_inactiveBridges.contains(bridge)) {
      _inactiveBridges.add(bridge);
    }
    _udpBridges.remove(bridge);
    trafficManager.recordBridgeEnd(bridge.id, now);
  }

  // endregion

  // region Security

  Future<void> _updateSecurityConfig(TunnelSecurityConfig newConfig, [String? updateKey]) async {
    securityConfig = newConfig;
    logger.info('updated tunnel security config: ${newConfig.summary()}');
    await _sendControlMessage(
      R2HControlMessage(
        tunnelSecurityConfigUpdated: TunnelSecurityConfigUpdatedPayload(
          key: updateKey ?? '',
          config: newConfig,
        ),
      ),
    );
  }

  Future<void> fixSecurityConfigViolations() async {
    final config = securityConfig;

    final removalBridgeIds = <int>{};
    for (final pair in _bridgeIdToGuestRemoteAddress.entries) {
      final id = pair.key;
      final host = pair.value;

      if (removalBridgeIds.contains(id)) {
        continue;
      }

      // if(config.)
    }
  }

  NewConnectionRejectionReason? _checkGuestSocketSecurityConfig(Socket socket) {
    final addressHost = socket.remoteAddress.host;
    if (securityConfig.allowWhitelistOnly) {
      if (!securityConfig.whitelist.contains(addressHost)) {
        return NewConnectionRejectionReason.NOT_WHITELISTED;
      }
    }
    if (securityConfig.blacklist.contains(addressHost)) {
      return NewConnectionRejectionReason.BLACKLISTED;
    }
    return null;
  }

  // endregion

  // region Info and Snapshot

  // info

  late final _lastInfo = TunnelInfo(
    controlPort: controlPort,
    hostPort: hostPort,
    guestPort: guestPort,
    hostAddress: hostAddress,
    createTime: Int64(createTime),
    callbackAddress: callbackAddress,
    callbackToken: callbackToken,
    endData: _endData,
    id: id,
    key: key,
    password: password,
    protocolTypes: protocolTypes,
    statusSnapshot: statusSnapshot(),
    trafficRecord: trafficManager.buildRecord(),
    customData: customData,
  );

  TunnelInfo asInfo() {
    _lastInfo.statusSnapshot = statusSnapshot();
    _lastInfo.trafficRecord = trafficManager.buildRecord();

    if (_endData != null) {
      _lastInfo.endData = _endData!;
    }

    return _lastInfo;
  }

  // snapshot

  late final _lastStatusSnapshot = TunnelStatusSnapshot(
    timestamp: FastForwardTime.nowMs64(),
    controlClientEndpoint: _controlSocket?.remoteAddress,
    hostToRelayTraffic: hostToRelayTrafficCounter.snapshot(),
    relayToHostTraffic: relayToHostTrafficCounter.snapshot(),
    bridges: [..._tcpBridges, ..._udpBridges.allBridges].map((b) => b.snapshot()).toList(),
    inactiveBridges: _inactiveBridges.map((b) => b.snapshot()).toList(),
    endData: _endData,
  );

  TunnelStatusSnapshot statusSnapshot() {
    _lastStatusSnapshot.timestamp = FastForwardTime.nowMs64();
    // traffics
    _lastStatusSnapshot.hostToRelayTraffic = hostToRelayTrafficCounter.snapshot();
    _lastStatusSnapshot.relayToHostTraffic = relayToHostTrafficCounter.snapshot();

    // control endpoint
    final controlSocketEndpoint = _controlSocket?.remoteAddress;
    if (controlSocketEndpoint != null) {
      _lastStatusSnapshot.controlClientEndpoint = controlSocketEndpoint;
    } else {
      _lastStatusSnapshot.clearControlClientEndpoint();
    }

    // bridges
    _lastStatusSnapshot.bridges.clear();
    _lastStatusSnapshot.bridges.addAll([..._tcpBridges, ..._udpBridges.allBridges].map((b) => b.snapshot()));
    _lastStatusSnapshot.inactiveBridges.clear();
    _lastStatusSnapshot.inactiveBridges.addAll(_inactiveBridges.map((b) => b.snapshot()));

    // end data
    if (_endData != null) {
      _lastStatusSnapshot.endData = _endData!;
    }

    return _lastStatusSnapshot;
  }

  // endregion

  // region Utils

  Timer _startTemporaryTimer(Duration duration, void Function() callback) {
    final timer = Timer(duration, callback);
    _temporaryTimers.add(timer);
    return timer;
  }

  // endregion
}
