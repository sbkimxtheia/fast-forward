import 'package:ff_common/proto/address.pb.dart';

extension AddressExtension on Address {
  String format() => hasPort() ? '$host:$port' : host;
}