import 'package:ff_common/logging/logger.dart';
import 'package:ff_relay/rest/rest_util.dart';
import 'package:shelf/shelf.dart';
import 'package:shelf/shelf_io.dart' as shelf_io;
import 'package:shelf_proxy/shelf_proxy.dart';

class FastForwardRelayProxy {
  final logger = Logger('proxy', 217);
  final int port;
  final Map<String, int> rules;
  late final handlers = rules.map((path, targetPort) => MapEntry(path, proxyHandler('http://localhost:$targetPort')));

  FastForwardRelayProxy({
    required this.port,
    required this.rules,
  });

  Future<Response> _handler(Request request) async {
    final host = request.headers['host'];
    if (host == null) {
      logger.warning('missing host header');
      return Response.notFound('Not Found');
    }

    logger.info('${request.method} ${host} ${request.url}');

    final isIp = RegExp(r'^\d{1,3}(\.\d{1,3}){3}$').hasMatch(host);
    if (isIp) {
      logger.info('host is an IP address, ignoring proxy');
      return request.ignore();
    }

    // <sub>.<relay>.<stage>.example.com
    final parts = host.split('.');
    if (parts.length != 5) {
      logger.warning('invalid host : $host');
      return request.ignore();
    }

    final sub = parts[0];
    final relayId = parts[1];
    final handler = handlers[sub];
    if (handler == null) {
      logger.warning('no handler found for subdomain : $sub');
      return request.ignore();
    }

    return handler(request);
  }

  Future<bool> start() async {
    final server = await shelf_io.serve(_handler, '0.0.0.0', port);
    logger.info('proxy server started on port ${server.port}');
    return true;
  }
}
