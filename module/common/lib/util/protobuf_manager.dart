import 'dart:io';
import 'dart:typed_data';

class ProtobufManager {
  final List<int> _receiveBuffer = [];

  int addPacket(IOSink sink, Uint8List payload) {
    final payloadLength = payload.length;

    final header = Uint8List(4);
    ByteData.view(header.buffer).setUint32(0, payloadLength, Endian.big);

    sink.add(header);
    sink.add(payload);
    return 4 + payloadLength;
  }

  Uint8List? receivePacket(Uint8List data) {
    _receiveBuffer.addAll(data);

    while (_receiveBuffer.length >= 4) {
      final payloadLength = ByteData.view(Uint8List.fromList(_receiveBuffer).buffer).getUint32(0, Endian.big);
      if (_receiveBuffer.length >= 4 + payloadLength) {
        final payload = Uint8List.fromList(_receiveBuffer.sublist(4, 4 + payloadLength));
        _receiveBuffer.removeRange(0, 4 + payloadLength);
        return payload;
      } else {
        break;
      }
    }
    return null;
  }

  void receivePacketWith(Uint8List data, void Function(Uint8List) onPacket) {

    final processedPacket = receivePacket(data);
    if (processedPacket != null) {
      onPacket(processedPacket);
      return;
    }
  }

  void clearReceiveBuffer() {
    _receiveBuffer.clear();
  }

  // core logic

  static Uint8List? findMessage(Uint8List bufferedBytes){

    final headerData = ByteData.view(Uint8List.fromList(bufferedBytes).buffer);
    final payloadLength = headerData.getUint32(0, Endian.big);
    if (bufferedBytes.length < 4 + payloadLength) {
      return null;
    }

    final packet = Uint8List.fromList(bufferedBytes.sublist(4, 4 + payloadLength));
    return packet;
  }
}
