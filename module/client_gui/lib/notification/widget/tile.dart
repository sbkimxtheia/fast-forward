import 'package:ff_client_gui/notification/notification.dart';
import 'package:ff_common_widget/container/light_box.dart';
import 'package:flutter/material.dart' hide Notification;

class NotificationTile extends StatelessWidget {
  final Notification notification;

  NotificationTile(this.notification, {super.key});

  @override
  Widget build(BuildContext context) {
    return LightBox(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 5,
        children: [
          Text(
            notification.title,
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
          ),
          if (notification.body != null)
            Text(
              notification.body!,
            ),
        ],
      ),
    );
  }
}
