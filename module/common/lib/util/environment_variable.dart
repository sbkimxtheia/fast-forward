import 'dart:io';

String? getEnvOrNull(String key) {
  final fromOption = String.fromEnvironment(key, defaultValue: '?????');
  if (fromOption != '?????') {
    return fromOption;
  }

  final fromPlatform = Platform.environment[key];
  return fromPlatform;
}

String getEnv(String key) {
  final got = getEnvOrNull(key);
  if (got == null) {
    throw Exception('Environment variable $key not found');
  }
  return got;
}
