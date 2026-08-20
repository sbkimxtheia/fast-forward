// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_rest.dart';

// **************************************************************************
// ShelfRouterGenerator
// **************************************************************************

Router _$FastForwardRelayAdminRestRouter(FastForwardRelayAdminRest service) {
  final router = Router();
  router.add('GET', r'/tunnel/summary', service.tunnelListSummaryGet);
  router.add('GET', r'/tunnel/list', service.tunnelListGet);
  router.add('GET', r'/tunnel/<key>', service.tunnelGet);
  router.add('DELETE', r'/tunnel/<key>', service.tunnelDelete);
  router.add('POST', r'/tunnel', service.tunnelPost);
  return router;
}
