import 'dart:async';
import 'dart:convert';

import 'package:ff_client_gui/activation/activation.dart';
import 'package:ff_client_gui/activation/state.dart';
import 'package:ff_client_gui/api/api.dart';
import 'package:ff_client_gui/auth/credential.dart';
import 'package:ff_client_gui/auth/login_session.dart';
import 'package:ff_client_gui/notification/manager.dart';
import 'package:ff_client_gui/tunnel/client.dart';
import 'package:ff_common/logging/logger.dart';
import 'package:ff_common/server/response_extension.dart';

class FastForwardClientCore {
  const FastForwardClientCore._();

  static final logger = Logger('core', 225);

  static late final String version, buildNumber;
  static late final String osName, osVersion;

  static String get clientName => 'FastForwardClient/v${version}+${buildNumber}; ${osName} ${osVersion};';

  // api
  static late final FastForwardApiForClient api;

  // activation
  static ActivationState _activationState = ActivationInitialState();
  static final _activationStateStreamController = StreamController<int>.broadcast();

  // init
  static Future<void> init({
    required bool debugMode,
    required String version,
    required String buildNumber,
    required String osName,
    required String osVersion,
  }) async {
    logger.info('initializing FastForwardClientCore with debugMode=$debugMode');

    // package
    FastForwardClientCore.version = version;
    FastForwardClientCore.buildNumber = buildNumber;
    FastForwardClientCore.osName = osName;
    FastForwardClientCore.osVersion = osVersion;

    // api
    api = FastForwardApiForClient(
      debugMode: debugMode,
      agent: clientName,
    );

    // notifications
    await NotificationManager.init();
  }

  // activation
  static late final activationStateStream = _activationStateStreamController.stream;

  static ActivationState get activationState => _activationState;

  static Activation? get activationOrNull {
    if (_activationState case ActivationPresentState s) {
      return s.activation;
    }
    return null;
  }

  static Future<void> fetchActivation({
    required UserCredential credential,
  }) async {
    logger.info('fetching activation with auth token length ${credential.authToken.length}');

    if (_activationState is ActivationFetchingState) {
      logger.warning('fetchActivation called while already fetching activation, ignoring');
      return;
    }

    // mark
    _activationState = ActivationFetchingState(startTime: DateTime.now());
    _activationStateStreamController.add(0);

    // fetch
    final response = await api.post(
      '/app/activate',
      jsonEncode({
        'authToken': credential.authToken,
      }),
    );

    if (response == null || !response.ok) {
      logger.error('activation request failed, response: $response');
      _activationState = ActivationErrorState(
        statusCode: response?.statusCode,
        serverErrorCode: null,
      );
      _activationStateStreamController.add(0);
      return;
    }

    final json = response.json();
    _activationState = ActivationPresentState(
      Activation(
        credential: credential,
        duration: 1000000000000,
      ),
      DateTime.now().millisecondsSinceEpoch,
    );
    _activationStateStreamController.add(0);
    logger.info('activation fetched successfully');
  }
}
