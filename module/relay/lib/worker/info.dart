import 'package:ff_common/proto/tunnel.pb.dart';

class WorkerInfo {
  final int timestamp;
  final List<TunnelInfo> tunnels;

  WorkerInfo({
    required this.timestamp,
    required this.tunnels,
  });
}
