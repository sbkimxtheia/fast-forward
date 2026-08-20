import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:ff_common/proto/address.pb.dart';
import 'package:ff_common/util/internet_address.dart';
import 'package:ff_common/util/protobuf_manager.dart';
import 'package:mutex/mutex.dart';

class ControlSocketWrapper {
  final Socket socket;
  final Stream<Uint8List> dataStream;
  final ProtobufManager protobuf;
  final int connectTime, startTime;

  final _messageSendMutex = Mutex();

  final void Function(ControlSocketWrapper, Uint8List data) onData;
  final void Function(ControlSocketWrapper, (Object, StackTrace)?) onDone;

  late final StreamSubscription dataSubscription;
  late final remoteAddress = socket.remoteAddress.asAddress();

  ControlSocketWrapper({
    required this.socket,
    required this.dataStream,
    required this.protobuf,
    required this.connectTime,
    required this.startTime,
    required this.onData,
    required this.onDone,
  }) {
    dataSubscription = dataStream.listen(
      (data) => onData(this, data),
      onDone: () => onDone(this, null),
      onError: (e, stt) => onDone(this, (e, stt)),
    );
  }

  Future<int> sendMessage(Uint8List data) async {
    return await _messageSendMutex.protect(() async {
      protobuf.addPacket(socket, data);
      await socket.flush();
      return data.length;
    });
  }

  Future<void> destroy() async {
    await dataSubscription.cancel();
    socket.destroy();
  }
}
