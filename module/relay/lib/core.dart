import 'dart:async';

import 'package:ff_common/logging/logger.dart';
import 'package:ff_relay/proxy/proxy.dart';
import 'package:ff_relay/relay/relay.dart';
import 'package:ff_relay/rest/admin_rest.dart';
import 'package:ff_relay/rest/user_rest.dart';

class FastForwardRelayCore {
  const FastForwardRelayCore._();

  static final logger = Logger('core');

  // core
  static late final FastForwardRelay _relay;
  static late final FastForwardRelayAdminRest _adminRest;
  static late final FastForwardRelayUserRest _userRest;
  static late final FastForwardRelayProxy _proxy;

  // state
  static bool _initialized = false;
  static bool _busy = false;
  static final _stateStreamController = StreamController<int>.broadcast();
  static final stateStream = _stateStreamController.stream;

  // region state getters
  static bool get isBusy => _busy;

  static bool get isInitialized => _initialized;

  // endregion

  static Future<bool> initialize({
    required int workerCount,
    required String relayToken,
    required String environment,
  }) async {
    logger.info('initializing ...');
    logger.info(
      '''
      environment : $environment
      worker count : $workerCount
      '''
          .trim(),
    );

    try {
      // check
      if (_busy || _initialized || workerCount <= 0) {
        logger.warning('failed : invalid state or parameters (busy: $_busy, initialized: $_initialized, workerCount: $workerCount)');
        return false;
      }

      // mark
      _busy = true;
      _stateStreamController.add(0);

      // init
      final relay = _relay = await FastForwardRelay.create(
        workerCount: workerCount,
        relayToken: relayToken,
      );
      final relayInit = await relay.init();
      if (!relayInit) {
        logger.warning('failed to initialize relay');
        throw Exception('failed to initialize relay');
      }

      // rest (admin)
      final adminRest = _adminRest = FastForwardRelayAdminRest(
        relay: relay,
        environment: environment,
        authToken: relayToken,
        port: 9998,
      );
      await adminRest.start();

      // rest (user)
      final userRest = _userRest = FastForwardRelayUserRest(
        relay: relay,
        port: 9999,
      );
      await userRest.start();

      // proxy
      final proxy = _proxy = FastForwardRelayProxy(
        port: 80,
        rules: {
          'admin-rest': 9998,
          'rest': 9999,
        },
      );
      await proxy.start();

      _initialized = true;
      logger.info('initialized');
      return true;
    }
    // err
    catch (e, stt) {
      logger.error('exception during initialization', e, stt);
      return false;
    }
    // mark
    finally {
      _busy = false;
      _stateStreamController.add(1);
    }
  }

  static Future<void> dispose() async {
    logger.info('disposing ...');

    if (!_initialized) {
      logger.warning('failed : not initialized');
      return;
    }

    _busy = true;
    _stateStreamController.add(0);

    try {
      await _adminRest.stop();
      await _userRest.stop();
      await _relay.dispose();
      logger.info('disposed');
    } catch (e, stt) {
      logger.error('exception during disposal', e, stt);
    } finally {
      _initialized = false;
      _busy = false;
      _stateStreamController.add(1);
    }
  }
}
