import 'dart:convert';

import 'package:ff_common/logging/logger.dart';
import 'package:shelf/shelf.dart';
import 'package:shelf_router/shelf_router.dart';

abstract class FastForwardRest {

  abstract final Logger logger;

  Future<Response> Function(Request request) getRouter(String basePath, Router router) {
    final realRouter = Router(
      notFoundHandler: (req) {
        logger.warning('no handler found for request : ${req.method} ${req.url}');
        req.hijack((stream) {
          stream.sink.close();
        });
      },
    );
    realRouter.mount(basePath, router.call);
    return realRouter.call;
  }

  Response json(Object data) => Response.ok(
    jsonEncode(data),
    headers: {'Content-Type': 'application/json'},
  );

  Response bytes(List<int> data) => Response.ok(
    data,
    headers: {'Content-Type': 'application/octet-stream'},
  );
}
