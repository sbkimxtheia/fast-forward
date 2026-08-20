import 'package:ff_client_gui/activation/activation.dart';

sealed class ActivationState {}

class ActivationInitialState extends ActivationState {}

class ActivationFetchingState extends ActivationState {
  final DateTime startTime;

  ActivationFetchingState({
    required this.startTime,
  });
}

class ActivationPresentState extends ActivationState {
  final Activation activation;
  final int timestamp;

  ActivationPresentState(this.activation, this.timestamp);
}

class ActivationErrorState extends ActivationState {
  final int? statusCode;
  final int? serverErrorCode;

  ActivationErrorState({
    required this.statusCode,
    required this.serverErrorCode,
  });
}

class ActivationExpiredState extends ActivationState {
  final ActivationPresentState priorState;

  ActivationExpiredState(this.priorState);
}
