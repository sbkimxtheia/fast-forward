// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_rest.dart';

// **************************************************************************
// ShelfRouterGenerator
// **************************************************************************

Router _$FastForwardRelayUserRestRouter(FastForwardRelayUserRest service) {
  final router = Router();
  router.add('GET', r'/ping', service.pingGet);
  router.add('POST', r'/tunnel/<key>/control', service.tunnelControlPost);
  return router;
}
