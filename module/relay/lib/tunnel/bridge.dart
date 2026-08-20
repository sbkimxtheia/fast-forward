import 'package:ff_common/logging/logger.dart';
import 'package:ff_common/proto/tunnel.pb.dart';

abstract class TunnelBridge {
  final int id;
  late final logger = Logger('bridge-$id', 229, 2);

  TunnelBridge({
    required this.id,
  });

  BridgeSnapshot snapshot();

  bool get isActive => exitData == null;

  BridgeExitData? get exitData;

  Future<bool> exit(BridgeExitReason reason);
}
