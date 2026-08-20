import 'dart:io';
import 'dart:typed_data';

class TunnelPendingGuestWrapperUDP {
  final int bridgeId;
  final String pairingCode;
  final InternetAddress address;
  final int port;
  final int connectTimeMs;
  final List<Uint8List> bufferedData = [];
  DateTime lastActivityAt = DateTime.now();

  TunnelPendingGuestWrapperUDP({
    required this.bridgeId,
    required this.pairingCode,
    required this.address,
    required this.port,
    required this.connectTimeMs,
  });

  void touch() {
    lastActivityAt = DateTime.now();
  }
}
