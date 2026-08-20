import 'dart:io';

import 'package:ff_common/proto/address.pb.dart';

extension InternetAddressExtension on InternetAddress {
  Address asAddress([int? port]) => Address(host: host, port: port);
}