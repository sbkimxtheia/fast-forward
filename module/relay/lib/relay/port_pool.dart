import 'dart:math';

import 'package:ff_common/logging/logger.dart';
import 'package:mutex/mutex.dart';

class FFRelayPortPool {
  final logger = Logger('port-pool');
  final int randomPortStart, randomPortEnd;
  late final maxPortCount = randomPortEnd - randomPortStart + 1;
  final Set<int> _usedPorts = {};
  final Set<int> _bannedPorts = { 27015, 27016 };
  final _mutex = Mutex();

  FFRelayPortPool({
    required this.randomPortStart,
    required this.randomPortEnd,
  });

  Future<bool> isPortAvailable(int port) async => _mutex.protect(() async {
    return !_usedPorts.contains(port);
  });

  Future<List<int>?> acquireUnreservedPorts(int count) async => _mutex.protect(() async {
    logger.info('requesting $count ports. used: ${_usedPorts.length}/$maxPortCount');

    final usedPortCount = _usedPorts.length;
    final space = maxPortCount - usedPortCount;
    if (space < count) {
      logger.warning('not enough available ports. requested: $count, available: $space');
      return null; // Not enough available ports
    }

    final acquiredPorts = <int>{};
    while (acquiredPorts.length < count) {
      final randomPort = Random().nextInt(maxPortCount) + randomPortStart;
      if (!_usedPorts.contains(randomPort) && !acquiredPorts.contains(randomPort) && !_bannedPorts.contains(randomPort)) {
        acquiredPorts.add(randomPort);
        _usedPorts.add(randomPort);
      }
    }

    logger.info('acquired ports: ${acquiredPorts.join(', ')}');
    return acquiredPorts.toList();
  });

  Future<void> releasePorts(List<int> ports) async => _mutex.protect(() async {
    for (var port in ports) {
      _usedPorts.remove(port);
    }
  });
}
