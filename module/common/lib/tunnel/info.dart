import 'package:ff_common/proto/tunnel.pb.dart';

extension TunnelInfoExtension on TunnelInfo{
  TunnelSummary asSummary() {
    final status = statusSnapshot;
    return TunnelSummary(
      guestPort: guestPort,
      createTime: createTime,
      endData: hasEndData() ? endData : null,
      id: id,
      key: key,
      hostToRelayTraffic: status.hostToRelayTraffic,
      relayToHostTraffic: status.relayToHostTraffic,
      bridges: [...status.bridges, ...status.inactiveBridges],
      hasCustomData: hasCustomData(),
    );
  }
}