import 'dart:convert' show jsonDecode, jsonEncode;
import 'dart:io';

import 'package:ff_common/logging/logger.dart';
import 'package:ff_relay/relay/relay.dart';
import 'package:shelf/shelf.dart';
import 'package:shelf/shelf_io.dart' as io;
import 'package:shelf_router/shelf_router.dart';

import 'rest.dart';

part 'user_rest.g.dart';

class FastForwardRelayUserRest extends FastForwardRest {
  @override
  final Logger logger = Logger('rest', 215);

  final FastForwardRelay relay;
  final int port;

  HttpServer? _server;

  FastForwardRelayUserRest({
    required this.relay,
    required this.port,
  });

  Future<void> start() async {
    logger.info('starting rest server on port $port ...');

    if (_server != null) {
      logger.warning('failed : server is already running on port ${_server!.port}');
      return;
    }

    final handler = Pipeline()
        .addMiddleware(logRequests(logger: logger.logFromShelf)) // logger
        .addHandler(getRouter('/ff/rest', _$FastForwardRelayUserRestRouter(this)));

    final server = _server = await io.serve(handler, 'localhost', port);
    logger.info('rest server started on port ${server.port}');
  }

  Future<void> stop() async {
    logger.info('stopping rest server ...');
    if (_server == null) {
      logger.warning('failed : server is not running');
      return;
    }
    await _server?.close();
  }

  @Route.get('/ping')
  Future<Response> pingGet(Request request) async {
    return Response.ok('pong');
  }

  @Route.post('/tunnel/<key>/control')
  Future<Response> tunnelControlPost(Request request) async {
    final key = request.params['key']!;
    final tunnel = await relay.getTunnelByKey(key);
    if (tunnel == null) return Response.notFound('-');

    // TODO
    return Response.ok('ok');
  }
}
