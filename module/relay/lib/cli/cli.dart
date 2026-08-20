import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:ff_common/logging/logger.dart';
import 'package:ff_common/util/environment_variable.dart';
import 'package:ff_relay/core.dart';
import 'package:ff_relay/relay/relay.dart';
import 'package:ff_relay/rest/admin_rest.dart';

class FastForwardRelayCliApp {
  final logger = Logger('app-cli', 228);
  late final FastForwardRelay relay;
  final _exitCompleter = Completer<int>();

  Future<bool> init(List<String> args) async {
    logger.info('initializing CLI with args: $args');

    logger.info('initializing core ...');
    final success = await FastForwardRelayCore.initialize(
      workerCount: 4,
      environment: getEnv('FF_ENVIRONMENT'),
      relayToken: getEnv('FF_RELAY_TOKEN'),
    );

    if (!success) {
      logger.error('failed to initialize core.');
      return false;
    }

    logger.info('core initialized');
    logger.info('CLI initialization complete');
    return true;
  }

  Future<int> start() async {
    logger.info('starting CLI ...');

    final sigIntSub = ProcessSignal.sigint.watch().listen((signal) async {
      logger.info('SIGINT ${signal} received, disposing core ...');

      await FastForwardRelayCore.dispose();
      logger.info('core disposed, exiting CLI with code 0');
      if (!_exitCompleter.isCompleted) _exitCompleter.complete(0);
    });

    final stdInSub = stdin.transform(utf8.decoder).transform(const LineSplitter()).listen((line) {
      final input = line.trim().toLowerCase();

      final handler = _commands[input];
      if (handler == null) {
        logger.warning('unknown command : ${input}');
        logger.warning('available commands : ${_commands.keys.join(', ')}');
        return;
      }

      handler(_CliCommandContext(app: this));
    });

    logger.info('started CLI, now waiting for command or SIGINT');
    final exitCode = await _exitCompleter.future;

    // 5. 자원 정리 (리스너 해제)
    await sigIntSub.cancel();
    await stdInSub.cancel();

    logger.info('Relay CLI safely shut down with exit code $exitCode');
    return exitCode;
  }

  bool tryExitWith(int code) {
    if (_exitCompleter.isCompleted) return false;
    _exitCompleter.complete(code);
    return true;
  }

  //
  static final _commands = <String, void Function(_CliCommandContext context)>{
    'exit': (ctx) async {
      await FastForwardRelayCore.dispose();
    },
    'status': (ctx) {
      for (final worker in ctx.app.relay.workers) {
        ctx.logger.info('worker #${worker.index} :');
        ctx.logger.info('  - busy level : ${worker.busyLevel}');
      }
    },
  };
}

class _CliCommandContext {
  final FastForwardRelayCliApp app;
  late final logger = app.logger;

  _CliCommandContext({required this.app});
}
