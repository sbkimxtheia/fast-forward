import 'dart:ui';

import 'package:ff_common/proto/tunnel.pbenum.dart';

extension ProtocolTypeExtension on ProtocolType{
  Color get color {
    switch (this) {
      case ProtocolType.TCP:
        return const Color(0xFF69F0AE);
      case ProtocolType.UDP:
        return const Color(0xFFFFD740);
      default:
        return const Color(0xFF9E9E9E);
    }
  }
}