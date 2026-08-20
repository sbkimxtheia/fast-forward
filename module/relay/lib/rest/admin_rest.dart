import 'dart:convert' show jsonDecode, jsonEncode;
import 'dart:io';

import 'package:ff_common/logging/logger.dart';
import 'package:ff_common/proto/tunnel.pb.dart';
import 'package:ff_common/tunnel/info.dart';
import 'package:ff_relay/relay/relay.dart';
import 'package:ff_relay/rest/rest_util.dart';
import 'package:shelf/shelf.dart';
import 'package:shelf/shelf_io.dart' as io;
import 'package:shelf_router/shelf_router.dart';

import 'rest.dart';

part 'admin_rest.g.dart';

class FastForwardRelayAdminRest extends FastForwardRest {
  @override
  final Logger logger = Logger('admin-rest', 210);

  final String environment;
  final String authToken;
  final int port;
  late final requiresEnvironmentMatch = environment.toUpperCase().contains('PROD');

  final FastForwardRelay relay;

  HttpServer? _server;

  FastForwardRelayAdminRest({
    required this.environment,
    required this.authToken,
    required this.relay,
    this.port = 80,
  });

  Future<void> start() async {
    logger.info('starting rest server on port $port ...');

    if (_server != null) {
      logger.warning('failed : server is already running on port ${_server!.port}');
      return;
    }

    final handler = Pipeline()
        .addMiddleware(logRequests(logger: logger.logFromShelf)) // logger
        .addMiddleware(authMiddleware()) // protect endpoints with authentication
        .addHandler(getRouter('/ff/admin-rest', _$FastForwardRelayAdminRestRouter(this)));

    final server = _server = await io.serve(handler, 'localhost', port);
    logger.info('server started on port ${server.port}');
  }

  Future<void> stop() async {
    logger.info('stopping rest server on port $port ...');
    if (_server == null) {
      logger.warning('failed : server is not running');
      return;
    }
    await _server?.close();
  }

  @Route.get('/tunnel/summary')
  Future<Response> tunnelListSummaryGet(Request request) async {
    final tunnels = await relay.listTunnels();
    final summaries = tunnels.map((t) => t.asSummary()).toList();
    return bytes(TunnelSummaryList(tunnels: summaries).writeToBuffer());
  }

  @Route.get('/tunnel/list')
  Future<Response> tunnelListGet(Request request) async {
    return bytes(TunnelInfoList(tunnels: await relay.listTunnels()).writeToBuffer());
  }

  @Route.get('/tunnel/<key>')
  Future<Response> tunnelGet(Request request, String key) async {
    final tunnel = await relay.getTunnelByKey(key);
    if (tunnel == null) {
      return Response.notFound('Tunnel not found');
    }
    return bytes(tunnel.writeToBuffer());
  }

  @Route.delete('/tunnel/<key>')
  Future<Response> tunnelDelete(Request request, String key) async {
    final tunnel = await relay.getTunnelByKey(key);
    if (tunnel == null) {
      return Response.notFound('Tunnel not found');
    }

    final reason = request.url.queryParameters['reason'] ?? '?';
    final info = await relay.stopTunnelByKey(key, reason);
    if (info == null) {
      return Response.internalServerError(body: 'failed to delete tunnel');
    }
    return Response.ok('tunnel deleted');
  }

  @Route.post('/tunnel')
  Future<Response> tunnelPost(Request request) async {
    final payload = await request.readAsString();
    final data = jsonDecode(payload);
    final tunnelInfo = await relay.createTunnel(
      bandwidthLimit: data['bandwidthLimit'],
      key: data['key'],
      hostAddress: data['hostAddress'],
      customData: data['customData'],
      callbackAddress: data['callbackAddress'],
      callbackToken: data['callbackToken'],
      securityConfig: TunnelSecurityConfig.fromJson(jsonEncode(data['securityConfig'])),
    );
    if (tunnelInfo == null) {
      return Response.internalServerError();
    }

    return json(tunnelInfo.toProto3Json()!);
  }

  bool _checkRequestAuth(Request request) {
    if (requiresEnvironmentMatch) {
      final requestEnv = request.headers['X-FF-Relay-Environment'];
      if (requestEnv == null || requestEnv != environment) {
        logger.warning('environment mismatch: expected $environment, got $requestEnv');
        return false;
      }
    }

    final authHeader = request.headers['X-FF-Relay-Admin-Authorization'];
    if (authHeader == null || !authHeader.startsWith('Bearer ')) {
      logger.warning('missing or invalid Authorization header');
      return false;
    }

    final token = authHeader.substring(7); // 'Bearer ' 제외한 토큰값

    if (token != authToken) {
      logger.warning('invalid token');
      return false;
    }

    return true;
  }

  Middleware authMiddleware() {
    return (Handler innerHandler) {
      return (Request request) async {
        final passedAuth = _checkRequestAuth(request);
        if (!passedAuth) {
          return request.ignore();
        }

        return await innerHandler(request);
      };
    };
  }
}
