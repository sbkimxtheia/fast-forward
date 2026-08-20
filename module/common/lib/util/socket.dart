import 'dart:io';

import 'package:ff_common/proto/address.pb.dart';
import 'package:ff_common/util/internet_address.dart';

extension SocketExtension on Socket {
  String formatRemoteAddress() => '${remoteAddress.host}:${remotePort}';
  Address get remoteAddressFF => remoteAddress.asAddress(remotePort);
}

extension UdpSocketExtension on RawDatagramSocket{
  String formatAddress() => '${address.host}:${port}';
}