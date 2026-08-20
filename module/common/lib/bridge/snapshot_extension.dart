import 'package:ff_common/proto/traffic.pb.dart';
import 'package:ff_common/proto/tunnel.pb.dart';
import 'package:ff_common/traffic/snapshot.dart';

extension BridgeSnapshotExtension on BridgeSnapshot {
  TrafficSnapshot get fasterTraffic => guestToHostTraffic.isFasterThan(hostToGuestTraffic) ? guestToHostTraffic : hostToGuestTraffic;

  TrafficSnapshot get slowerTraffic => guestToHostTraffic.isSlowerThan(hostToGuestTraffic) ? guestToHostTraffic : hostToGuestTraffic;
  bool get isActive => !hasExitData();

  Duration uptime(int currentTime) {
    final endTimeMs = isActive ? currentTime : exitData.timestamp.toInt();
    return Duration(milliseconds: endTimeMs - startTime.toInt());
  }


}
