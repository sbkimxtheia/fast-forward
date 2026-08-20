import 'dart:io';

import 'package:ff_common/util/environment_variable.dart';
import 'package:ff_relay/bandwidth/limiter_dummy.dart';
import 'package:ff_relay/bandwidth/limiter_linux.dart';

abstract interface class BandwidthLimiter {
  Future<bool> init();

  Future<bool> limitEgress(int port, int kbps, {int? burstKb});

  Future<bool> limitIngress(int port, int kbps, {int? burstKb});

  Future<bool> removeEgressLimit(int port);

  Future<bool> removeIngressLimit(int port);

  //
  static BandwidthLimiter ofPlatform() {
    if (Platform.isLinux) {
      return LinuxBandwidthLimiter(interface: getEnvOrNull('FF_RELAY_NETWORK_INTERFACE') ?? 'eth0');
    }
    return DummyBandwidthLimiter();
  }
}
