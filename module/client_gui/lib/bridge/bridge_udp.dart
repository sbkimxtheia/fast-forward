import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:ff_client_gui/bridge/bridge.dart';
import 'package:ff_common/logging/logger.dart';
import 'package:ff_common/proto/message_h2r.pb.dart';
import 'package:ff_common/proto/message_r2h.pb.dart';
import 'package:ff_common/proto/tunnel.pb.dart';

class BridgeUDP extends Bridge {
  final logger = Logger('udp-bridge', 229, 2);

  final InternetAddress relayIp;
  final int hostPort;
  final int gamePort;
  final void Function(BridgeUDP, (Object, StackTrace)?) onEnd;

  final RawDatagramSocket hostSocket, gameSocket;
  StreamSubscription<RawSocketEvent>? _relaySub;
  StreamSubscription<RawSocketEvent>? _localSub;

  final List<Uint8List> _packetsBeforeVerified = [];
  bool _verified = false;

  late DateTime lastTouchTime = createTime;

  BridgeUDP({
    required super.id,
    required super.remoteAddress,
    required this.relayIp,

    required this.hostSocket,
    required this.hostPort,
    required this.gameSocket,
    required this.gamePort,

    required this.onEnd,
  });

  @override
  String get label => 'bridge-${id.toString().padLeft(3, '0')} (UDP)';

  Future<void> start(String pairingCode, Duration verificationTimeout) async {
    logger.info('starting ...');

    _relaySub = hostSocket.listen(_onRelayEvent, onError: (e, st) => stop((e, st)));
    _localSub = gameSocket.listen(_onLocalEvent, onError: (e, st) => stop((e, st)));

    logger.info('sockets listening, sending verify packet to relay ...');
    final verify = H2RHostSocketVerifyPacket(
      bridgeId: id,
      paringCode: pairingCode,
      protocolType: ProtocolType.UDP,
    ).writeToBuffer();
    hostSocket!.send(verify, relayIp, hostPort);
    logger.info('udp bridge started and verify packet sent.');
  }

  @override
  Future<void> stop([(Object, StackTrace)? error]) async {
    await _relaySub?.cancel();
    await _localSub?.cancel();
    hostSocket?.close();
    gameSocket?.close();
    onEnd(this, error);
  }

  void _onRelayEvent(RawSocketEvent event) {
    if (event != RawSocketEvent.read) return;
    final relaySocket = hostSocket;
    final localSocket = gameSocket;
    if (relaySocket == null || localSocket == null) return;

    final datagram = relaySocket.receive();
    if (datagram == null) return;

    if (_verified) {
      localSocket.send(datagram.data, InternetAddress.loopbackIPv4, gamePort);
      return;
    }

    try {
      final packet = R2HHostSocketVerifiedPacket.fromBuffer(datagram.data);

      _verified = true;
      verificationCompleter.complete(true);
      logger.info('udp host socket verified successfully, ready to relay game data.');

      for (var data in _packetsBeforeVerified) {
        localSocket.send(data, InternetAddress.loopbackIPv4, gamePort);
      }
      _packetsBeforeVerified.clear();
    } catch (e, stt) {
      _packetsBeforeVerified.add(datagram.data);
      logger.warning('received non-verification packet before verified, ignoring. error: $e, stt: $stt');
    }
  }

  void _onLocalEvent(RawSocketEvent event) {
    if (event != RawSocketEvent.read) return;
    final relaySocket = hostSocket;
    final localSocket = gameSocket;
    if (relaySocket == null || localSocket == null) return;

    final datagram = localSocket.receive();
    if (datagram == null) return;

    relaySocket.send(datagram.data, relayIp, hostPort);
    lastTouchTime = DateTime.now();
  }

  // static

  static final _staticLogger = Logger('udp-bridge-util', 228, 2);

  static Future<InternetAddress?> resolveRelayHost(String relayHost) async {
    try {
      final relayIps = await InternetAddress.lookup(relayHost, type: InternetAddressType.IPv4);
      if (relayIps.isEmpty) {
        _staticLogger.error('failed to resolve relay host $relayHost');
        return null;
      }

      final relayIp = relayIps.first;
      _staticLogger.info('relay host $relayHost resolved to ${relayIp.address}');
      return relayIp;
    } catch (e, stt) {
      _staticLogger.error('error resolving relay host $relayHost: $e, stt: $stt');
      return null;
    }
  }
}
