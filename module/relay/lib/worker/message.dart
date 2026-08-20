import 'dart:isolate';

import 'package:ff_common/proto/tunnel.pb.dart';
import 'package:ff_relay/tunnel/creation_option.dart';
import 'package:ff_relay/worker/info.dart';
import 'package:uuid/uuid.dart';

// region Holder to Worker Messages

abstract class HolderToWorkerMessage {}

abstract class HolderToWorkerRequest<TResponse> extends HolderToWorkerMessage {
  final String requestId = Uuid().v4();
}

// endregion

// region Worker to Holder Messages

abstract class WorkerToHolderMessage {}

abstract class WorkerToHolderResponse extends WorkerToHolderMessage {
  final String requestId;

  WorkerToHolderResponse({
    required this.requestId,
  });
}

class W2HErrorResponse extends WorkerToHolderResponse {
  final String errorMessage;

  W2HErrorResponse({
    required String requestId,
    required this.errorMessage,
  }) : super(requestId: requestId);
}

// worker lifecycle

class W2HWorkerInitiatedMessage extends WorkerToHolderMessage {
  final SendPort sendPort;

  W2HWorkerInitiatedMessage({
    required this.sendPort,
  });
}

class W2HWorkerStateSyncMessage extends WorkerToHolderMessage {
  final WorkerInfo workerInfo;

  W2HWorkerStateSyncMessage({required this.workerInfo});
}

// tunnel lifecycle

class W2HTunnelStoppedMessage extends WorkerToHolderMessage {
  final TunnelInfo info;

  W2HTunnelStoppedMessage({
    required this.info,
  });
}

// endregion

// region Request and Response

// --- worker stop

class H2WWorkerStopRequest extends HolderToWorkerRequest<W2HWorkerStopResponse> {

}

class W2HWorkerStopResponse extends WorkerToHolderResponse {
  final bool disposed;
  W2HWorkerStopResponse({
    required super.requestId,
    required this.disposed,
  });
}

// --- tunnel create

class H2WTunnelCreateRequest extends HolderToWorkerRequest<W2HTunnelCreatedResponse> {
  final TunnelCreateOption option;

  H2WTunnelCreateRequest({
    required this.option,
  });
}

class W2HTunnelCreatedResponse extends WorkerToHolderResponse {
  final TunnelInfo? info;

  W2HTunnelCreatedResponse({
    required super.requestId,
    required this.info,
  });
}

// --- tunnel stop

class H2WTunnelStopRequest extends HolderToWorkerRequest<W2HTunnelStopResponse> {
  final String tunnelKey;
  final String reason;

  H2WTunnelStopRequest({
    required this.tunnelKey,
    required this.reason,
  });
}

class W2HTunnelStopResponse extends WorkerToHolderResponse {
  final TunnelInfo? info;

  W2HTunnelStopResponse({
    required super.requestId,
    required this.info,
  });
}

// endregion
