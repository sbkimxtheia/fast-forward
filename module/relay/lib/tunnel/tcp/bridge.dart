import 'dart:async';
import 'package:ff_relay/tunnel/bridge.dart';
import 'package:fixnum/fixnum.dart';
import 'dart:io';
import 'dart:typed_data';

import 'package:ff_common/proto/address.pb.dart';
import 'package:ff_common/proto/tunnel.pb.dart';
import 'package:ff_common/traffic/counter.dart';

class TunnelBridgeTCP extends TunnelBridge {
  final int guestConnectTime;
  final int startTime = DateTime.now().millisecondsSinceEpoch;
  final Socket host, guest;
  final Stream<Uint8List> hostStream, guestStream;

  // traffic
  final void Function(TrafficCounter, int addBytes) onHostToGuestSpeedUpdate, onGuestToHostSpeedUpdate;
  late final hostToGuestCounter = TrafficCounter(onSpeedUpdate: onHostToGuestSpeedUpdate),
      guestToHostCounter = TrafficCounter(onSpeedUpdate: onGuestToHostSpeedUpdate);

  late final StreamSubscription<Uint8List> hostToGuestSub, guestToHostSub;
  final void Function(TunnelBridgeTCP) onExit;

  final List<Uint8List> initialGuestBufferedData;

  bool _freezeSnapshot = false;

  BridgeExitData? _exitData;

  @override
  BridgeExitData? get exitData => _exitData;

  TunnelBridgeTCP.start({
    required super.id,
    required this.host,
    required this.hostStream,
    required this.guestStream,
    required this.guestConnectTime,
    required this.initialGuestBufferedData,
    required this.guest,
    required this.onExit,
    required this.onHostToGuestSpeedUpdate,
    required this.onGuestToHostSpeedUpdate,
  }) {
    hostToGuestSub = hostStream.listen(
      _onHostData,
      onDone: () => _onSocketDone(host),
      onError: (e, stt) => _onDataError(host, e, stt),
    );

    guestToHostSub = guestStream.listen(
      _onGuestData,
      onDone: () => _onSocketDone(guest),
      onError: (e, stt) => _onDataError(guest, e, stt),
    );

    // handle initial buffered data from guest
    for (final data in initialGuestBufferedData) {
      _onGuestData(data);
    }

    initialGuestBufferedData.clear();
  }

  // lifecycle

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
    onExit(this);

    await hostToGuestSub.cancel();
    await guestToHostSub.cancel();

    host.destroy();
    guest.destroy();
    return true;
  }

  // data handling

  void _onSocketDone(Socket socket) {
    if (socket == host) {
      exit(BridgeExitReason.BRIDGE_ERROR);
    } else if (socket == guest) {
      exit(BridgeExitReason.GUEST_DISCONNECTED);
    } else {
      exit(BridgeExitReason.BRIDGE_ERROR);
    }
  }

  void _onDataError(Socket socket, Object error, StackTrace stt) {
    exit(BridgeExitReason.BRIDGE_ERROR);
  }

  void _onHostData(Uint8List data) {
    if (_exitData != null) {
      return;
    }

    hostToGuestCounter.record(data.length);
    try {
      guest.add(data);
    } catch (e, stt) {
      logger.error('failed to send data to guest');
    }
  }

  void _onGuestData(Uint8List data) {
    if (_exitData != null) {
      return;
    }

    guestToHostCounter.record(data.length);
    try {
      host.add(data);
    } catch (e, stt) {
      logger.error('failed to send data to host');
    }
  }

  // snapshot

  late final _snapshot = BridgeSnapshot(
    id: id,
    startTime: Int64(startTime),
    protocolType: ProtocolType.TCP,
    exitData: exitData,
    hostEndpoint: Address(host: host.remoteAddress.host, port: host.remotePort),
    guestEndpoint: Address(host: guest.remoteAddress.host, port: guest.remotePort),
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
