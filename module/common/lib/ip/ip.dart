import 'package:ff_common/proto/ip.pb.dart';

extension IpInfoExtension on IpInfo {
  String countryFlagImageUrl() {
    return 'https://flagcdn.com/w320/${countryCode.toLowerCase()}.png';
  }

  String webMapUrl() {
    return 'https://www.google.com/maps/search/?api=1&query=${lat},${lon}';
  }
}
