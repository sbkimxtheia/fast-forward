import 'package:ff_common/bridge/snapshot_extension.dart';
import 'package:ff_common/proto/traffic.pb.dart';
import 'package:ff_common/proto/tunnel.pb.dart';
import 'package:ff_common/traffic/utils.dart';
import 'package:ff_common/util/iterable.dart';

extension TunnelStatusSnapshotExtension on TunnelStatusSnapshot {
  String summary() {
    return 'bridges : ${bridges.length} (${inactiveBridges.length} inactive)';
  }

  bool isInactiveBridgeId(int id) => inactiveBridges.any((b) => b.id == id) || bridges.any((b) => b.id == id && !b.isActive);

  bool get hasActiveBridges => bridges.any((b) => b.isActive);

  TrafficSnapshot get totalHostToGuestTraffic =>
      TrafficUtils.mergeSnapshots([...bridges.map((b) => b.hostToGuestTraffic), ...inactiveBridges.map((b) => b.hostToGuestTraffic)]);

  TrafficSnapshot get totalGuestToHostTraffic =>
      TrafficUtils.mergeSnapshots([...bridges.map((b) => b.guestToHostTraffic), ...inactiveBridges.map((b) => b.guestToHostTraffic)]);

  TrafficSnapshot get totalGameTraffic => TrafficUtils.mergeSnapshots([totalHostToGuestTraffic, totalGuestToHostTraffic]);

  TrafficSnapshot get totalControlTraffic => TrafficUtils.mergeSnapshots([relayToHostTraffic, hostToRelayTraffic]);

  TrafficSnapshot get totalTraffic => TrafficUtils.mergeSnapshots([totalControlTraffic, totalGameTraffic]);

  BridgeSnapshot? getBridgeSnapshot(int id) {
    return bridges.firstWhereOrNull((b) => b.id == id) ?? inactiveBridges.firstWhereOrNull((b) => b.id == id);
  }
}
