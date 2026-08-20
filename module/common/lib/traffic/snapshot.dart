import 'package:ff_common/proto/traffic.pb.dart';

extension TrafficSnapshotExtension on TrafficSnapshot {
  bool isFasterThan(TrafficSnapshot other) {
    return speedBytesPerSecond > other.speedBytesPerSecond;
  }

  bool isSlowerThan(TrafficSnapshot other) {
    return speedBytesPerSecond < other.speedBytesPerSecond;
  }
}
