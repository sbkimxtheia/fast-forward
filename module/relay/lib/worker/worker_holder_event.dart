import 'package:ff_common/proto/tunnel.pb.dart';

sealed class TunnelWorkerHolderEvent {
}


// class TunnelCreatedEvent extends TunnelWorkerHolderEvent {
//   final TunnelInfo tunnelInfo;
//
//   TunnelCreatedEvent({required this.tunnelInfo});
// }

class TunnelStoppedEvent extends TunnelWorkerHolderEvent {
  final TunnelInfo tunnelInfo;

  TunnelStoppedEvent({required this.tunnelInfo});
}