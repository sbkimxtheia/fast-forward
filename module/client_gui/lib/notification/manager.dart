import 'dart:async';

import 'package:ff_client_gui/notification/notification.dart';
import 'package:ff_common/logging/logger.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationManager {
  static final logger = Logger('notifications', 168);
  static final plugin = FlutterLocalNotificationsPlugin();
  static final List<Notification> notifications = [];

  static final _stateStreamController = StreamController<int>.broadcast();
  static final stateStream = _stateStreamController.stream;

  static Future<void> init() async {
    logger.info('initializing ...');
    logger.info('initializing plugin ...');
    final result = await plugin.initialize(
      settings: InitializationSettings(
        windows: WindowsInitializationSettings(
          appName: 'Fast Forward',
          appUserModelId: 'kr.sbxt.xtheia.fast_forward',
          guid: '5b42266b-aa99-4fb2-9f1e-0a3aa10af403',
          iconPath: 'data/flutter_assets/asset/icon.png',
        ),
      ),
    );

    logger.info('plugin initialized : $result');
  }

  static void createNotification(Notification notification) async {
    notifications.add(notification);
    _stateStreamController.add(notification.id);

    //
    notification.showNative();
  }

  static Future<void> showNativeNotifcation({
    required int id,
    required String title,
    String? body,
  }) async {
    await plugin.show(
      id: id,
      title: title,
      body: body,
    );
  }
}
