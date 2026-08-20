import 'package:ff_common/proto/tunnel.pb.dart';

class TunnelCreateOption {
  final String key;
  final int id;
  final String password;
  final String hostAddress;
  final String callbackAddress, callbackToken;
  final String? customData;
  final int controlPort, hostPort, guestPort;
  final TunnelSecurityConfig securityConfig;
  final ProtocolType protocolType;

  TunnelCreateOption({
    required this.key,
    required this.id,
    required this.hostAddress,
    required this.callbackAddress,
    required this.password,
    required this.customData,
    required this.callbackToken,
    required this.controlPort,
    required this.hostPort,
    required this.guestPort,
    required this.securityConfig,
    this.protocolType = ProtocolType.TCP,
  });

  List<int> get publicPorts => [controlPort, hostPort, guestPort];
}
