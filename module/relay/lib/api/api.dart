import 'package:ff_common/server/connector.dart';

class FastForwardApiForRelay extends FastForwardServerConnector {
  final String relayToken;
  FastForwardApiForRelay({
    required super.debugMode,
    required super.agent,
    required this.relayToken,
  });

  @override
  Map<String, String> headers() {
    final sup = super.headers();
    sup['X-FF-Relay-Token'] = relayToken;
    return sup;
  }
}
