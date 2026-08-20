import 'dart:io';

import 'package:ff_common/proto/address.pb.dart';
import 'package:ff_common/proto/tunnel.pb.dart';
import 'package:ff_common/traffic/counter.dart';
import 'package:ff_relay/tunnel/bridge.dart';
import 'package:fixnum/fixnum.dart';

class TunnelBridgeUDP extends TunnelBridge {
  final int startTime;

  final InternetAddress hostAddress;
  final int hostPort;
  final InternetAddress guestAddress;
  final int guestPort;

  // traffic
  final void Function(TrafficCounter, int addBytes) onHostToGuestSpeedUpdate, onGuestToHostSpeedUpdate;
  late final hostToGuestCounter = TrafficCounter(onSpeedUpdate: onHostToGuestSpeedUpdate),
      guestToHostCounter = TrafficCounter(onSpeedUpdate: onGuestToHostSpeedUpdate);

  DateTime lastActivityAt = DateTime.now();
  bool _freezeSnapshot = false;

  BridgeExitData? _exitData;

  @override
  BridgeExitData? get exitData => _exitData;



  TunnelBridgeUDP({
    required super.id,
    required this.startTime,
    required this.hostAddress,
    required this.hostPort,
    required this.guestAddress,
    required this.guestPort,

    required this.onHostToGuestSpeedUpdate,
    required this.onGuestToHostSpeedUpdate,
  });

  void touch() {
    lastActivityAt = DateTime.now();
  }

  @override
  Future<bool> exit(BridgeExitReason reason) async {
    if (_exitData != null) {
      return false;
    }

    guestToHostCounter.stop();
    hostToGuestCounter.stop();

    _exitData = BridgeExitData(
      reason: reason,
      timestamp: Int64(DateTime.now().millisecondsSinceEpoch),
    );
    return true;
  }

  // snapshot
  late final _snapshot = BridgeSnapshot(
    id: id,
    protocolType: ProtocolType.UDP,
    startTime: Int64(startTime),
    hostEndpoint: Address(host: hostAddress.host, port: hostPort),
    guestEndpoint: Address(host: guestAddress.host, port: guestPort),
    guestToHostTraffic: guestToHostCounter.snapshot(),
    hostToGuestTraffic: hostToGuestCounter.snapshot(),
  );

  @override
  BridgeSnapshot snapshot() {
    if (_freezeSnapshot) {
      return _snapshot;
    }

    _snapshot.guestToHostTraffic = guestToHostCounter.snapshot();
    _snapshot.hostToGuestTraffic = hostToGuestCounter.snapshot();

    if (_exitData != null) {
      _snapshot.exitData = _exitData!;
      _freezeSnapshot = true;
    }
    return _snapshot;
  }
}
