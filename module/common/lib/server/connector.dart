import 'dart:convert';
import 'dart:io';
import 'package:ff_common/logging/logger.dart';
import 'package:ff_common/util/environment_variable.dart';
import 'package:http/http.dart' as http;
import 'package:ff_common/core.dart';

class FastForwardServerConnector {
  final Logger logger = Logger('api', 229);
  final bool debugMode;
  final String agent;

  FastForwardServerConnector({
    required this.debugMode,
    required this.agent,
  }); // instance class because auth token

  static final _overrideUrl = getEnvOrNull('FF_SERVER_URL');
  static const _debugUrl = 'http://localhost:5173';
  static const _productionUrl = 'https://ff-sandbox.xtheia.kr';

  String get baseUrl => (_overrideUrl != null && _overrideUrl!.isNotEmpty) ? _overrideUrl! : (debugMode ? _debugUrl : _productionUrl);

  String url(String path) => '$baseUrl/__/api$path';

  Map<String, String> headers() {
    final def = {
      'User-Agent': agent,
    };
    return def;
  }

  Future<http.Response?> get(String path) async {
    logger.info('GET $path');

    final now = DateTime.now();
    try {
      final response = await http.get(
        Uri.parse(url(path)),
        headers: headers(),
      );
      final duration = DateTime.now().difference(now);
      logger.info('GET $path -> ${response.statusCode} (${duration.inMilliseconds}ms)');
      return response;
    } catch (e, stt) {
      final duration = DateTime.now().difference(now);
      logger.error('GET $path -> error: $e (${duration.inMilliseconds}ms)', e, stt);
      return null;
    }
  }

  Future<http.Response?> post(String path, [String? body]) async {
    logger.info('POST $path, body: ${body?.length} bytes');

    final now = DateTime.now();
    try {
      final response = await http.post(
        Uri.parse(url(path)),
        headers: headers(),
        body: body,
        encoding: utf8,
      );
      final duration = DateTime.now().difference(now);
      logger.info('POST $path -> ${response.statusCode} ${response.reasonPhrase} (${duration.inMilliseconds}ms)');

      return response;
    } catch (e, stt) {
      final duration = DateTime.now().difference(now);
      logger.error('POST $path -> error: $e (${duration.inMilliseconds}ms)', e, stt);
      return null;
    }
  }
}
