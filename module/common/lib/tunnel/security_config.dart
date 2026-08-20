import 'package:ff_common/proto/tunnel.pb.dart';

extension TunnelSecurityConfigExtension on TunnelSecurityConfig {
  String summary() {
    return 'whitelist(${allowWhitelistOnly ? 'enabled' : 'disabled'}) ${whitelist.length}, blacklist ${blacklist.length}';
  }

  TunnelSecurityConfig cloneInstance() {
    return TunnelSecurityConfig.fromBuffer(writeToBuffer());
  }
}
