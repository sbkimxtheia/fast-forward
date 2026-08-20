import 'dart:io';
import 'dart:async';

class SpeedLimiter {
  int maxBytesPerSecond; // 최대 속도 (Bytes/s)
  int _availableTokens = 0;
  DateTime _lastCheck = DateTime.now();

  SpeedLimiter(this.maxBytesPerSecond) {
    _availableTokens = maxBytesPerSecond;
  }

  /// 데이터를 보내기 전 허가를 받는 함수
  Future<void> acquire(int bytes) async {
    while (true) {
      final now = DateTime.now();
      final elapsed = now.difference(_lastCheck).inMilliseconds;

      // 1. 경과 시간에 따라 토큰 충전
      if (elapsed > 0) {
        _availableTokens += (elapsed * maxBytesPerSecond) ~/ 1000;
        if (_availableTokens > maxBytesPerSecond) _availableTokens = maxBytesPerSecond;
        _lastCheck = now;
      }

      // 2. 토큰이 충분하면 통과
      if (_availableTokens >= bytes) {
        _availableTokens -= bytes;
        return;
      }

      // 3. 토큰이 부족하면 잠시 대기 (10ms) 후 재시도
      await Future.delayed(Duration(milliseconds: 10));
    }
  }
}

