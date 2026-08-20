import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

class PendingGuestSocketWrapperTCP {
  final int bridgeId;
  final String pairingCode;
  final int connectTime;
  final Socket socket;
  final Stream<Uint8List> dataStream;

  final List<Uint8List> _bufferedData = [];
  late final StreamSubscription _bufferedDataSub;
  bool _done = false;

  bool get isDoneEarly => _done;

  int get bufferedDataLength => _bufferedData.fold(0, (sum, data) => sum + data.length);

  PendingGuestSocketWrapperTCP({
    required this.bridgeId,
    required this.pairingCode,
    required this.connectTime,
    required this.socket,
    required this.dataStream,
  }) {
    // keep data stream alive until paired or timeout
    _bufferedDataSub = dataStream.listen(
      (data) {
        if (_done) {
          return;
        }
        _bufferedData.add(data);
      },
      onDone: () {
        _done = true;
      },
    );
  }

  List<Uint8List> consumeBufferedData() {
    final data = List<Uint8List>.from(_bufferedData);
    _bufferedData.clear();
    _bufferedDataSub.cancel();
    return data;
  }
}
