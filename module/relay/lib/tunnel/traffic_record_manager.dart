import 'package:ff_common/proto/address.pb.dart';
import 'package:ff_common/proto/traffic.pb.dart';
import 'package:ff_common/proto/tunnel.pb.dart';
import 'package:ff_common/time/time.dart';
import 'package:fixnum/fixnum.dart';

class TunnelTrafficRecordManager {
  final List<TunnelTrafficPeriodRecord> _frozenRecords = [];
  final Map<int, Address> _bridgeGuestEndpoints = {};
  _TunnelTrafficPeriodRecordBuilder? _currentRecordBuilder;

  TunnelTrafficRecordManager();

  // record

  void recordRelayToHost(int bytes) {
    _updateCurrent((builder) => builder.relayToHostTraffic.add(bytes));
  }

  void recordHostToRelay(int bytes) {
    _updateCurrent((builder) => builder.hostToRelayTraffic.add(bytes));
  }

  // bridge record

  void recordBridgeStart(int bridgeId, int timestamp, Address guestEndpoint) {
    _bridgeGuestEndpoints[bridgeId] = guestEndpoint;
    _updateCurrent(
      (builder) => builder.updateBridge(bridgeId, (b) {
        b.startTime = timestamp;
      }),
    );
  }

  void recordBridgeEnd(int bridgeId, int timestamp) {
    _updateCurrent(
      (builder) => builder.updateBridge(bridgeId, (b) {
        if (b.endTime != null) {
          // todo warn?
          return;
        }
        b.endTime = timestamp;
      }),
    );
  }

  void recordBridgeHostToGuest(int bridgeId, int bytes) {
    _updateCurrent((builder) => builder.updateBridge(bridgeId, (b) => b.hostToGuestTraffic.add(bytes)));
  }

  void recordBridgeGuestToHost(int bridgeId, int bytes) {
    _updateCurrent((builder) => builder.updateBridge(bridgeId, (b) => b.guestToHostTraffic.add(bytes)));
  }

  // build
  TunnelTrafficRecord buildRecord() {
    final data = TunnelTrafficRecord(
      records: [
        ..._frozenRecords,
        if (_currentRecordBuilder != null) _currentRecordBuilder!.build(),
      ],
    );
    return data;
  }

  // self util

  void _updateCurrent(void Function(_TunnelTrafficPeriodRecordBuilder) editor) {
    final item = _getCurrentBuilder();
    editor(item);
  }

  _TunnelTrafficPeriodRecordBuilder _getCurrentBuilder([int? now]) {
    now ??= FastForwardTime.nowMs();
    final period = _calculatePeriod(now);

    //
    if (_currentRecordBuilder != null) {
      if (_currentRecordBuilder!.periodIndex == period.index) {
        return _currentRecordBuilder!;
      }

      _frozenRecords.add(_currentRecordBuilder!.build());
    }

    final newBuilder = _TunnelTrafficPeriodRecordBuilder(
      periodIndex: period.index,
      startTime: period.startTime,
      endTime: period.endTime,
      bridgeGuestEndpoints: _bridgeGuestEndpoints,
    );
    _currentRecordBuilder = newBuilder;
    return newBuilder;
  }

  // period
  static const int _periodStart = 1767225600000; // 2026 01 01 UTC
  static const int _periodDuration = 3 * 60 * 1000; // 3 minutes
  static _TrafficPeriod _calculatePeriod(int now) {
    final index = ((now - _periodStart) / _periodDuration).floor();
    final startTime = _periodStart + index * _periodDuration;
    final endTime = startTime + _periodDuration;
    return _TrafficPeriod(
      index: index,
      startTime: startTime,
      endTime: endTime,
    );
  }
}

class _TunnelTrafficPeriodRecordBuilder {
  final int periodIndex, startTime, endTime;
  final _TrafficRecordBuilder relayToHostTraffic = _TrafficRecordBuilder(), hostToRelayTraffic = _TrafficRecordBuilder();
  final bridges = <int, _BridgeTrafficRecordBuilder>{};
  final Map<int, Address> bridgeGuestEndpoints;

  _TunnelTrafficPeriodRecordBuilder({
    required this.periodIndex,
    required this.startTime,
    required this.endTime,
    required this.bridgeGuestEndpoints,
  });

  void updateBridge(int bridgeId, void Function(_BridgeTrafficRecordBuilder) editor) {
    final item = bridges[bridgeId] ??= _BridgeTrafficRecordBuilder(
      bridgeId: bridgeId,
      guestEndpoint: bridgeGuestEndpoints[bridgeId]!,
    );
    editor(item);
  }

  TunnelTrafficPeriodRecord build() {
    return TunnelTrafficPeriodRecord(
      periodIndex: periodIndex,
      startTime: Int64(startTime),
      endTime: Int64(endTime),

      //
      relayToHostTraffic: relayToHostTraffic.build(),
      hostToRelayTraffic: hostToRelayTraffic.build(),
      bridgeTrafficRecords: bridges.values.map((b) => b.buildBridgeRecord()).toList(),
    );
  }
}

class _BridgeTrafficRecordBuilder {
  final int bridgeId;
  final Address guestEndpoint;
  final _TrafficRecordBuilder hostToGuestTraffic = _TrafficRecordBuilder(), guestToHostTraffic = _TrafficRecordBuilder();
  int? startTime, endTime;

  _BridgeTrafficRecordBuilder({
    required this.bridgeId,
    required this.guestEndpoint,
  });

  BridgeTrafficRecord buildBridgeRecord() {
    return BridgeTrafficRecord(
      id: bridgeId,
      guestEndpoint: guestEndpoint,
      startTime: startTime == null ? null : Int64(startTime!),
      endTime: endTime == null ? null : Int64(endTime!),
      hostToGuestTraffic: hostToGuestTraffic.build(),
      guestToHostTraffic: guestToHostTraffic.build(),
    );
  }
}

class _TrafficRecordBuilder {
  int bytes = 0, packets = 0;

  void add(int bytes) {
    this.bytes += bytes;
    this.packets += 1;
  }

  TrafficRecord build() {
    return TrafficRecord(
      totalBytes: Int64(bytes),
      totalPackets: Int64(packets),
    );
  }
}

class _TrafficPeriod {
  final int index, startTime, endTime;

  _TrafficPeriod({
    required this.index,
    required this.startTime,
    required this.endTime,
  });
}
