import 'dart:io';

import 'package:ff_relay/tunnel/udp/bridge.dart';

class UdpBridgeMap {
  final Map<int, TunnelBridgeUDP> _byHostAddress = {};
  final Map<int, TunnelBridgeUDP> _byGuestAddress = {};

  void add(TunnelBridgeUDP bridge) {
    _byHostAddress[generateFastKey(bridge.hostAddress, bridge.hostPort)] = bridge;
    _byGuestAddress[generateFastKey(bridge.guestAddress, bridge.guestPort)] = bridge;
  }

  void clear() {
    _byHostAddress.clear();
    _byGuestAddress.clear();
  }

  TunnelBridgeUDP? getByHostAddress(InternetAddress address, int port) {
    return _byHostAddress[generateFastKey(address, port)];
  }

  TunnelBridgeUDP? getByGuestAddress(InternetAddress address, int port) {
    return _byGuestAddress[generateFastKey(address, port)];
  }

  void remove(TunnelBridgeUDP bridge) {
    _byHostAddress.remove(generateFastKey(bridge.hostAddress, bridge.hostPort));
    _byGuestAddress.remove(generateFastKey(bridge.guestAddress, bridge.guestPort));
  }

  List<TunnelBridgeUDP> get allBridges => _byHostAddress.values.toList();


  //
  static int generateFastKey(InternetAddress address, int port) {
    // rawAddress는 [192, 168, 0, 1] 같은 Uint8List입니다.
    final bytes = address.rawAddress;

    // 4바이트 IP를 하나의 32비트 정수로 변환 후 16비트 밀어 올림
    // 그 뒤에 포트 번호를 더함 (비트 OR 연산)
    int ipInt = (bytes[0] << 24) | (bytes[1] << 16) | (bytes[2] << 8) | bytes[3];

    // 결과: [32비트 IP][16비트 Port] 형태의 64비트 정수
    return (ipInt << 16) | port;
  }
}
