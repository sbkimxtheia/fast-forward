import 'package:ff_common/logging/logger.dart';

import 'limiter.dart';

class DummyBandwidthLimiter implements BandwidthLimiter {
  final logger = Logger('dummy-limiter');

  @override
  Future<bool> init() {
    logger.info('initializing dummy bandwidth limiter (no actual limits will be applied)');
    return Future.value(true);
  }

  @override
  Future<bool> limitEgress(int port, int kbps, {int? burstKb}) {
    logger.info('dummy limitEgress called: port=$port, kbps=$kbps, burstKb=${burstKb ?? 'default'} (no actual limit applied)');
    return Future.value(true);
  }

  @override
  Future<bool> limitIngress(int port, int kbps, {int? burstKb}) {
    logger.info('dummy limitIngress called: port=$port, kbps=$kbps, burstKb=${burstKb ?? 'default'} (no actual limit applied)');
    return Future.value(true);
  }

  @override
  Future<bool> removeEgressLimit(int port) {
    logger.info('dummy removeEgressLimit called: port=$port (no actual limit removed)');
    return Future.value(true);
  }

  @override
  Future<bool> removeIngressLimit(int port) {
    logger.info('dummy removeIngressLimit called: port=$port (no actual limit removed)');
    return Future.value(true);
  }
}
