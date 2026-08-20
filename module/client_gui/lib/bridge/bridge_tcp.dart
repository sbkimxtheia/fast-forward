import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:ff_common/logging/logger.dart';
import 'package:ff_common/proto/message_h2r.pb.dart';
import 'package:ff_common/proto/message_r2h.pb.dart';
import 'package:ff_common/proto/tunnel.pb.dart';
import 'package:ff_common/traffic/counter.dart';
import 'package:ff_common/util/protobuf_manager.dart';

import 'bridge.dart';

class BridgeTCP extends Bridge {
  late final logger = Logger('bridge-${id.toString().padLeft(3, '0')}', 229, 2);

  final Socket hostSocket, gameSocket;
  final void Function(BridgeTCP, (Object, StackTrace)?) _onEnd;

  //
  final localToRelayTrafficCounter = TrafficCounter();
  final relayToLocalTrafficCounter = TrafficCounter();

  // state
  bool _socketVerified = false;
  StreamSubscription? _hostDataSub, _gameDataSub;

  BridgeTCP({
    required super.id,
    required super.remoteAddress,
    required this.hostSocket,
    required this.gameSocket,
    required void Function(BridgeTCP, (Object, StackTrace)?)? onEnd,
  }) : _onEnd = onEnd ?? ((_, __) {});

  @override
  String get label => 'bridge-${id.toString().padLeft(3, '0')} (TCP)';

  Future<void> start(String pairingCode, Duration verificationTimeout) async {
    // Keep a single host socket subscription so there is no listener-switch gap.
    final bufferedVerificationBytes = <int>[];
    _hostDataSub = hostSocket.listen(
      (data) {
        // if already verified, directly bridge data to game socket
        if (_socketVerified) {
          gameSocket.add(data);
          relayToLocalTrafficCounter.record(data.length);
          return;
        }

        // buffer only verification bytes
        bufferedVerificationBytes.addAll(data);
        if (bufferedVerificationBytes.length < 4) {
          return;
        }

        final headerData = ByteData.view(Uint8List.fromList(bufferedVerificationBytes).buffer);
        final payloadLength = headerData.getUint32(0, Endian.big);
        if (bufferedVerificationBytes.length < 4 + payloadLength) {
          return;
        }

        final packet = Uint8List.fromList(bufferedVerificationBytes.sublist(4, 4 + payloadLength));

        R2HHostSocketVerifiedPacket verifiedPacket;
        try {
          verifiedPacket = R2HHostSocketVerifiedPacket.fromBuffer(packet);
        } catch (e) {
          logger.warning('received invalid verification response, ignoring');
          return;
        }

        logger.info('received successful verification response. bridge id ${verifiedPacket.bridgeId}');
        _setVerifyResult(true);

        final tailLength = bufferedVerificationBytes.length - (4 + payloadLength);
        if (tailLength > 0) {
          final tailBytes = bufferedVerificationBytes.sublist(4 + payloadLength);
          gameSocket.add(tailBytes);
          relayToLocalTrafficCounter.record(tailBytes.length);
          logger.info('added buffered tail bytes to local game socket, length: ${tailBytes.length} bytes');
        }
        bufferedVerificationBytes.clear();
      },
      onDone: () {
        _onSocketDone(hostSocket, null);
      },
      onError: (e, stt) {
        _onSocketDone(hostSocket, (e, stt));
      },
    );

    // send pairing code to host data socket
    ProtobufManager().addPacket(
      hostSocket,
      H2RHostSocketVerifyPacket(
        bridgeId: id,
        paringCode: pairingCode,
        protocolType: ProtocolType.TCP,
      ).writeToBuffer(),
    );
    await hostSocket.flush();
    _waitForVerification(verificationTimeout); // no await, let it run in background
    logger.info('tcp bridge started and verify packet sent');
  }

  Future<void> _waitForVerification(Duration verificationTimeout) async {
    // wait for verification result with timeout
    final verified = await verificationCompleter.future.timeout(
      verificationTimeout,
      onTimeout: () {
        logger.warning('verification timed out');
        return false;
      },
    );

    // on fail
    if (!verified) {
      logger.warning('verification failed, closing sockets');
      stop();
      return;
    }

    // on success, start bridging data from game socket to host socket
    _gameDataSub = gameSocket.listen(
      (data) {
        hostSocket.add(data);
        localToRelayTrafficCounter.record(data.length);
      },
      onDone: () => _onSocketDone(gameSocket, null),
      onError: (e, stt) => _onSocketDone(gameSocket, (e, stt)),
    );

    logger.info('now bridging data!');
  }

  @override
  Future<void> stop([(Object, StackTrace)? error]) async {
    await _destroy();
    _onEnd(this, error);
  }

  void _setVerifyResult(bool success) {
    _socketVerified = success;
    if (!verificationCompleter.isCompleted) {
      verificationCompleter.complete(success);
    }
  }

  Future<void> _destroy() async {
    await _hostDataSub?.cancel();
    await _gameDataSub?.cancel();

    hostSocket.destroy();
    gameSocket.destroy();
  }

  void _onSocketDone(Socket socket, (Object, StackTrace)? error) {
    logger.info('socket done');
    if (error != null) {
      logger.error('socket done with error', error.$1, error.$2);
    }
    stop(error);
  }
}
