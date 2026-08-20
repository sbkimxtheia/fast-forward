import 'dart:ffi';

import 'package:fixnum/fixnum.dart';
import 'package:ff_common/proto/traffic.pb.dart';
import 'package:json_annotation/json_annotation.dart';

class TrafficUtils {
  static TrafficSnapshot mergeSnapshots(Iterable<TrafficSnapshot> trafficSnapshots) {
    return TrafficSnapshot(
      totalBytes: trafficSnapshots.fold<Int64>(Int64(0), (prev, element) => prev + element.totalBytes),
      totalPackets: trafficSnapshots.fold<Int64>(Int64(0), (prev, element) => prev + element.totalPackets),
      speedBytesPerSecond: trafficSnapshots.fold<int>(0, (prev, element) => prev + element.speedBytesPerSecond),
    );
  }
}
