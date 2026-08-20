import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:ff_common/util/protobuf_manager.dart';

class ControlSocketWrapper {
  final ProtobufManager protobuf;

  final Socket socket;
  final int connectTime;
  final int startTime;
  final Stream<Uint8List> dataStream;
  late final StreamSubscription dataStreamSubscription;

  final int guestPort, hostPort;

  final void Function(ControlSocketWrapper, Uint8List) onData;
  final void Function(ControlSocketWrapper, (Object, StackTrace)?) onDone;

  ControlSocketWrapper({
    required this.protobuf,
    required this.guestPort,
    required this.hostPort,
    required this.socket,
    required this.dataStream,
    required this.connectTime,
    required this.startTime,

    required this.onData,
    required this.onDone,
  }) {
    dataStreamSubscription = dataStream.listen(
      (data) => onData(this, data),
      onDone: () => onDone(this, null),
      onError: (e, stt) => onDone(this, (e, stt)),
    );
  }

  Future<void> destroy() async {
    await dataStreamSubscription.cancel();
    socket.destroy();
  }
}
