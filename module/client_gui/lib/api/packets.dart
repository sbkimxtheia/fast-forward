import 'package:ff_client_gui/relay/region.dart';
import 'package:ff_client_gui/tunnel/credential.dart';

class CreatedTunnel {
  final TunnelCredential credential;
  final RelayRegion region;

  CreatedTunnel({
    required this.credential,
    required this.region,
  });
}
