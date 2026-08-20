class Logger {
  final String prefix;
  late final prefixLength = prefix.replaceAll(RegExp(r'\x1B\[[0-9;]+m'), '').length;

  // https://en.wikipedia.org/wiki/ANSI_escape_code
  Logger(String name, [int color = 15, int nestedLevel = 0])
    : prefix = '\x1B[38;5;${color}m\x1B[1m${repeat(' ', nestedLevel * 2)}${name.padLeft(11, ' ')}$grey$reset';

  void _printWithPrefix(String message, [int color = 252]) {
    final lines = message.split('\n');
    for (var i = 0; i < lines.length; i++) {
      if (i == 0) {
        // ignore: avoid_print
        print('$prefix \x1B[38;5;${color}m${lines[i]}$reset');
      } else {
        // ignore: avoid_print
        print('${repeat(' ', prefixLength + 1)} \x1B[38;5;${color}m${lines[i]}$reset');
      }
    }
  }

  void info(String message) {
    _printWithPrefix(message);
  }

  void warning(String message, [Object? e, StackTrace? stackTrace]) {
    _printWithPrefix(message, 11);
    if (e != null) {
      _printWithPrefix('  Error: ${e}', 11);
    }
    if (stackTrace != null) {
      _printWithPrefix('  StackTrace: ${stackTrace.toString()}', 11);
    }
  }

  void error(String message, [Object? e, StackTrace? stackTrace]) {
    _printWithPrefix(message, 160);
    if (e != null) {
      _printWithPrefix('  Error: ${e}', 160);
    }
    if (stackTrace != null) {
      _printWithPrefix('  StackTrace: ${stackTrace.toString()}', 160);
    }
  }

  void logFromShelf(String message, bool isError) {
    if (isError) {
      error(message);
    } else {
      info(message);
    }
  }

  static String repeat(String str, int times) => List.filled(times, str).join();

  static const String reset = '\x1B[0m';
  static const String red = '\x1B[31m';
  static const String green = '\x1B[32m';
  static const String yellow = '\x1B[33m';
  static const String cyan = '\x1B[36m';
  static const String white = '\x1B[37m';
  static const String grey = '\x1B[90m';
}
