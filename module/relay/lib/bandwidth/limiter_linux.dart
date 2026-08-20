import 'dart:io';

import 'package:ff_common/logging/logger.dart';
import 'package:ff_relay/bandwidth/limiter.dart';

class LinuxBandwidthLimiter implements BandwidthLimiter {
  final String interface;
  late final logger = Logger('limiter');

  LinuxBandwidthLimiter({
    required this.interface,
  });

  /// 시스템 초기화 (기존 qdisc 제거 및 기본 설정)
  @override
  Future<bool> init() async {
    logger.info('initializing bandwidth limiter on interface $interface');
    try {
      await Process.run('sudo', ['tc', 'qdisc', 'del', 'dev', interface, 'root']);
      await Process.run('sudo', ['tc', 'qdisc', 'del', 'dev', interface, 'ingress']);

      await _runCommand('sudo', ['tc', 'qdisc', 'add', 'dev', interface, 'root', 'handle', '1:', 'htb', 'default', '10']);
      await _runCommand('sudo', ['tc', 'qdisc', 'add', 'dev', interface, 'ingress']);
      return true;
    } catch (e) {
      logger.warning('initialization failed (might be already initialized): $e');
      return false;
    }
  }

  /// 나가는 패킷(Egress) 속도 제한
  @override
  Future<bool> limitEgress(int port, int kbps, {int? burstKb}) async {
    try {
      int finalBurst = burstKb ?? _calculateDefaultBurst(kbps);
      logger.info('setting Egress limit: port=$port, kbps=$kbps, burstKb=$finalBurst');

      String hexId = port.toRadixString(16);

      await _runCommand('sudo', [
        'tc',
        'class',
        'add',
        'dev',
        interface,
        'parent',
        '1:',
        'classid',
        '1:$hexId',
        'htb',
        'rate',
        '${kbps}kbit',
        'ceil',
        '${kbps}kbit',
        'burst',
        '${finalBurst}kb',
      ]);

      await _runCommand('sudo', [
        'tc',
        'filter',
        'add',
        'dev',
        interface,
        'protocol',
        'ip',
        'parent',
        '1:',
        'prio',
        '1',
        'handle', // handle
        '0x${port}',
        'u32',
        'match',
        'ip',
        'sport',
        '$port',
        '0xffff',
        'flowid',
        '1:$hexId',
      ]);
      return true;
    } catch (e) {
      logger.warning('exception while setting Egress limit: $e');
      return false;
    }
  }

  /// 들어오는 패킷(Ingress) 속도 제한
  @override
  Future<bool> limitIngress(int port, int kbps, {int? burstKb}) async {
    try {
      int finalBurst = burstKb ?? _calculateDefaultBurst(kbps);
      logger.info('setting Ingress limit: port=$port, kbps=$kbps, burstKb=$finalBurst');

      await _runCommand('sudo', [
        'tc',
        'filter',
        'add',
        'dev',
        interface,
        'parent',
        'ffff:',
        'protocol',
        'ip',
        'prio',
        '1',
        'handle', // handle
        '0x${port}',
        'u32',
        'match',
        'ip',
        'dport',
        '$port',
        '0xffff',
        'police',
        'rate',
        '${kbps}kbit',
        'burst',
        '${finalBurst}kb',
        'drop',
        'flowid',
        ':1',
      ]);
      return true;
    } catch (e) {
      logger.warning('exception while setting Ingress limit: $e');
      return false;
    }
  }

  /// 특정 포트의 나가는(Egress) 제한 규칙 제거
  @override
  Future<bool> removeEgressLimit(int port) async {
    try {
      logger.info('clearing Egress limit for port $port');

      String hexId = port.toRadixString(16);

      // 1. 필터 삭제 (u32 필터에서 해당 포트 매칭 규칙 삭제)
      // 주의: u32 필터 삭제는 생성 시 사용한 prio와 매칭 조건을 정확히 입력해야 합니다.
      await Process.run('sudo', [
        'tc',
        'filter',
        'del',
        'dev',
        interface,
        'protocol',
        'ip',
        'parent',
        '1:',
        'prio',
        '1',
        'handle', // handle
        '0x${port}',
        'u32',
        'match',
        'ip',
        'sport',
        '$port',
        '0xffff',
      ]);

      // 2. 클래스 삭제
      await Process.run('sudo', ['tc', 'class', 'del', 'dev', interface, 'parent', '1:', 'classid', '1:$hexId']);
      return true;
    } catch (e) {
      logger.warning('exception while clearing Egress limit for port $port: $e');
      return false;
    }
  }

  /// 특정 포트의 들어오는(Ingress) 제한 규칙 제거
  @override
  Future<bool> removeIngressLimit(int port) async {
    try {
      logger.info('clearing Ingress limit for port $port');
      // Ingress는 클래스 없이 필터로만 작동하므로 해당 포트 필터만 삭제
      await Process.run('sudo', [
        'tc',
        'filter',
        'del',
        'dev',
        interface,
        'parent',
        'ffff:',
        'protocol',
        'ip',
        'prio',
        '1',
        'handle', // handle
        '0x${port}',
        'u32',
        'match',
        'ip',
        'dport',
        '$port',
        '0xffff',
      ]);

      return true;
    } catch (e) {
      logger.warning('exception while clearing Ingress limit for port $port: $e');
      return false;
    }
  }

  int _calculateDefaultBurst(int kbps) {
    int calculated = ((kbps / 8) * 2.5).toInt();
    return calculated < 15 ? 15 : calculated;
  }

  Future<void> _runCommand(String cmd, List<String> args) async {
    logger.info('running important command: $cmd ${args.join(' ')}');
    final result = await Process.run(cmd, args);
    logger.info('exit code: ${result.exitCode}');
    if (result.exitCode != 0) throw Exception(result.stderr);
  }
}