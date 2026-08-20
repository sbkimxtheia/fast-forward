import 'dart:async';

import 'package:ff_common/proto/traffic.pb.dart';

class BridgeTrafficRecorder {
  static final maxRecordCount = 500;

  final DateTime createdTime = DateTime.now();
  final Duration recordRetentionDuration;

  final List<BridgeTrafficRecord> records = [];
  final _stateStreamController = StreamController<void>.broadcast();
  late final stateStream = _stateStreamController.stream;

  DateTime? get lastRecordTime => records.lastOrNull?.timestamp;
  int _recordCount = 0;
  int _totalRecordCount = 0;

  BridgeTrafficRecorder({
    required this.recordRetentionDuration,
  });

  int get totalRecordCount => _totalRecordCount;

  BridgeTrafficRecord record({
    required TrafficSnapshot guestToHost,
    required TrafficSnapshot hostToGuest,
    DateTime? timestamp,
  }) {
    // add
    final added = BridgeTrafficRecord(
      index: _totalRecordCount,
      timestamp: timestamp ?? DateTime.now(),
      guestToHostTraffic: guestToHost,
      hostToGuestTraffic: hostToGuest,
    );
    records.add(added);
    _recordCount += 1;
    _totalRecordCount += 1;

    // remove old
    final startTime = added.timestamp.subtract(recordRetentionDuration).subtract(Duration(seconds: 10));
    int? removeEndIndex;
    for (int i = 0; i < _recordCount; i++) {
      if (records[i].timestamp.isAfter(startTime)) {
        break;
      }
      removeEndIndex = i;
    }
    if (removeEndIndex != null) {
      records.removeRange(0, removeEndIndex + 1);
      _recordCount -= (removeEndIndex + 1);
    }

    // remove old if count exceeds max
    if (_recordCount > maxRecordCount) {
      records.removeAt(0);
      _recordCount -= 1;
    }

    // notify
    _stateStreamController.add(null);
    return added;
  }

  BridgeTrafficRecord? getFastestRecord({
    DateTime? startTime,
  }) {
    BridgeTrafficRecord? maxRecord;
    int maxSpeed = 0;

    for (final record in records) {
      if (startTime != null && record.timestamp.isBefore(startTime)) {
        continue;
      }

      if (record.guestToHostTraffic.speedBytesPerSecond > maxSpeed) {
        maxSpeed = record.guestToHostTraffic.speedBytesPerSecond;
        maxRecord = record;
      }

      if (record.hostToGuestTraffic.speedBytesPerSecond > maxSpeed) {
        maxSpeed = record.hostToGuestTraffic.speedBytesPerSecond;
        maxRecord = record;
      }
    }

    return maxRecord;
  }
}

class BridgeTrafficRecord {
  final int index;
  final DateTime timestamp;
  final TrafficSnapshot guestToHostTraffic, hostToGuestTraffic;

  BridgeTrafficRecord({
    required this.index,
    required this.timestamp,
    required this.guestToHostTraffic,
    required this.hostToGuestTraffic,
  });

  bool isInTime(DateTime startTime, DateTime endTime) {
    return timestamp.isAfter(startTime) && timestamp.isBefore(endTime);
  }

  TrafficSnapshot get fasterTraffic =>
      guestToHostTraffic.speedBytesPerSecond >= hostToGuestTraffic.speedBytesPerSecond ? guestToHostTraffic : hostToGuestTraffic;
}
