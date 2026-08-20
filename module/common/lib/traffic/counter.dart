import 'dart:async';

import 'package:ff_common/proto/traffic.pb.dart';
import 'package:fixnum/fixnum.dart';

class TrafficCounter {
  static const gatherIntervalS = 1;

  final void Function(TrafficCounter, int addBytes) onSpeedUpdate;

  int _totalPackets = 0;
  int _currentBytes = 0;
  int _lastSpeed = 0; // 단위: Bytes/s
  int _totalBytes = 0;

  late final Timer? _timer;

  TrafficCounter({
    void Function(TrafficCounter, int)? onSpeedUpdate,
  }) : onSpeedUpdate = onSpeedUpdate ?? ((_, __) {}) {
    // 1초마다 현재까지 쌓인 바이트를 속도로 변환하고 초기화
    _timer = Timer.periodic(Duration(seconds: gatherIntervalS), _onEverySecond);
  }

  // 데이터가 지나갈 때마다 호출
  void record(int bytes) {
    _totalPackets += 1;
    _currentBytes += bytes;
    _totalBytes += bytes;
  }

  void _onEverySecond(Timer _) {
    final _addBytes = _currentBytes;
    _currentBytes = 0;
    _lastSpeed = _addBytes ~/ gatherIntervalS; // Bytes/s
    if (_lastSpeed > 0) {
      // print("📊 현재 속도: ${_formatSpeed(_lastSpeed)} | 총 전송량: ${_formatBytes(_totalBytes)}");
    }
    onSpeedUpdate(this, _addBytes);
  }

  String _formatSpeed(int bytes) {
    if (bytes < 1024) return "$bytes B/s";
    if (bytes < 1024 * 1024) return "${(bytes / 1024).toStringAsFixed(2)} KB/s";
    return "${(bytes / (1024 * 1024)).toStringAsFixed(2)} MB/s";
  }

  String _formatBytes(int bytes) {
    if (bytes < 1024 * 1024) return "${(bytes / 1024).toStringAsFixed(2)} KB";
    return "${(bytes / (1024 * 1024)).toStringAsFixed(2)} MB";
  }

  void stop() {
    _timer?.cancel();
    _lastSpeed = 0;
    _currentBytes = 0;
  }

  //

  TrafficSnapshot snapshot() {
    return TrafficSnapshot(
      totalBytes: Int64(_totalBytes),
      totalPackets: Int64(_totalPackets),
      speedBytesPerSecond: _lastSpeed,
    );
  }
}
