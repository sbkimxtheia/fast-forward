import 'dart:async';
import 'dart:io';

import 'package:ff_client_gui/tunnel/client.dart';
import 'package:ff_client_gui/core.dart';
import 'package:ff_common/logging/logger.dart';
import 'package:ff_common/proto/tunnel.pb.dart';

final class FFClientTunnelManager {
  const FFClientTunnelManager._();

  static final logger = Logger('tunnels', 225);
  static late final api = FastForwardClientCore.api;

  static final _stateStreamController = StreamController<void>.broadcast();
  static final stateStream = _stateStreamController.stream;

  // tunnel host clients
  static int _tunnelClientIdCounter = 0;
  static final List<TunnelHostClient> tunnelClients = [];
  static bool _busy = false;
  static final Map<String, StreamSubscription> _tunnelClientStateSubs = {};

  static bool get isBusy => _busy;

  static void _notifyStateChange() {
    _stateStreamController.add(null);
  }

  static Future<TunnelHostClient?> createTunnelClient({
    required int localGamePort,
    required String serverId,
    required TunnelSecurityConfig securityConfig,
  }) async {
    logger.info('creating tunnel client for local game port $localGamePort');

    if (_busy) {
      logger.warning('already busy creating tunnel client, ignoring request');
      return null;
    }

    _busy = true;
    _notifyStateChange();

    try {
      // api
      final createdTunnel = await api.tryCreateTunnel(serverId: serverId, securityConfig: securityConfig);
      if (createdTunnel == null) {
        logger.warning('failed : api request failed');
        return null;
      }

      // lookup ip
      logger.info('resolving relay host ${createdTunnel.region.address} ...');
      final relayIps = await InternetAddress.lookup(createdTunnel.region.address);
      if (relayIps.isEmpty) {
        logger.error('failed to resolve relay host ip');
        return null;
      }

      final relayIp = relayIps.first;
      logger.info('relay host ${createdTunnel.region.address} resolved to ${relayIp.address}');

      final client = TunnelHostClient(
        id: _tunnelClientIdCounter++,
        region: createdTunnel.region,
        relayIp: relayIp,
        tunnelKey: createdTunnel.credential.key,
        password: createdTunnel.credential.password,
        controlPort: createdTunnel.credential.controlPort,
        localGamePort: localGamePort,
      );
      final stateSub = client.stateStream.listen((ev) {
        if (client.disposed) {
          _tunnelClientStateSubs[client.sessionKey]?.cancel();
          _tunnelClientStateSubs.remove(client.sessionKey);
          tunnelClients.removeWhere((c) => c.sessionKey == client.sessionKey);
          _notifyStateChange();
        }
      });
      _tunnelClientStateSubs[client.sessionKey] = stateSub;
      tunnelClients.add(client);
      client.start();
      return client;
    }
    // on error
    catch (e, stt) {
      logger.error('exception while creating tunnel client', e, stt);
      return null;
    }
    // finally
    finally {
      _busy = false;
      _notifyStateChange();
    }
  }
}
