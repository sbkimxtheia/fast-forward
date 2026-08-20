import 'dart:convert';

import 'package:ff_client_gui/api/packets.dart';
import 'package:ff_client_gui/auth/credential.dart';
import 'package:ff_client_gui/auth/login_session.dart';
import 'package:ff_client_gui/core.dart';
import 'package:ff_client_gui/relay/region.dart';
import 'package:ff_client_gui/relay/region_list.dart';
import 'package:ff_client_gui/tunnel/credential.dart';
import 'package:ff_common/proto/ip.pb.dart';
import 'package:ff_common/proto/tunnel.pb.dart';
import 'package:ff_common/server/connector.dart';
import 'package:ff_common/server/response_extension.dart';
import 'package:flutter/material.dart';

class FastForwardApiForClient extends FastForwardServerConnector {
  FastForwardApiForClient({
    required super.debugMode,
    required super.agent,
  }) : super();

  @override
  Map<String, String> headers() {
    final sup = super.headers();
    final authToken = FastForwardClientCore.activationOrNull?.credential.authToken;
    if (authToken != null) {
      sup['Cookie'] = 'ff_auth_token=$authToken;';
    }
    return sup;
  }

  // login session

  Future<LoginSession?> tryRequestNewLoginSession() async {
    final response = await post('/login-session');
    if (response == null || !response.ok) {
      return null;
    }

    return response.jsonAs(LoginSession.fromJson);
  }

  Future<UserCredential?> tryCheckLoginSession(String sessionId, String password) async {
    final response = await post(
      '/login-session/${sessionId}/check',
      jsonEncode({
        'password': password,
      }),
    );

    if (response == null || !response.ok) {
      return null;
    }

    final json = response.json();
    final success = json['success'] as bool? ?? false;
    if (!success) {
      return null;
    }

    return UserCredential.fromJson(json['credential']);
  }

  // relay region
  Future<RelayRegionList?> tryFetchRelayRegionList() async {
    final response = await get('/app/relay/region');
    if (response == null || !response.ok) {
      return null;
    }

    final json = response.json();
    return RelayRegionList.fromJson(json);
  }

  // tunnel

  Future<CreatedTunnel?> tryCreateTunnel({
    required String serverId,
    required TunnelSecurityConfig securityConfig,
  }) async {
    final response = await post(
      '/app/tunnel',
      jsonEncode({
        'relayId': serverId,
        'securityConfig': securityConfig.writeToJsonMap(),
      }),
    );
    if (response == null || !response.ok) {
      return null;
    }
    final json = response.json();
    return CreatedTunnel(
      credential: TunnelCredential.fromJson(json['credential']),
      region: RelayRegion.fromJson(json['region']),
    );
  }

  // util
  Future<IpInfo?> tryGetIpInfo(String ip) async {
    final response = await get('/util/ip?target=${ip}');
    if (response == null || !response.ok) {
      return null;
    }
    return IpInfo.create()..mergeFromProto3Json(jsonDecode(response.body));
  }
}
