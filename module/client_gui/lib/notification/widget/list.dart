import 'package:ff_client_gui/notification/manager.dart';
import 'package:ff_client_gui/notification/notification.dart';
import 'package:ff_client_gui/notification/widget/tile.dart';
import 'package:flutter/material.dart' hide Notification;

class NotificationsWidget extends StatefulWidget {
  const NotificationsWidget({super.key});

  @override
  State<NotificationsWidget> createState() => _NotificationsWidgetState();
}

class _NotificationsWidgetState extends State<NotificationsWidget> {
  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: NotificationManager.stateStream,
      builder: (context, asyncSnapshot) {
        return Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [


                IconButton(
                  icon: Icon(Icons.add),
                  onPressed: () {
                    NotificationManager.createNotification(
                      Notification(title: 'test title', body: 'test body'),
                    );
                  },
                ),
              ],
            ),
            Divider(),
            Expanded(
              child: Builder(
                builder: (context) {

                  if(NotificationManager.notifications.isEmpty){
                    return Center(
                      child: Text('empty'),
                    );
                  }

                  return ListView.separated(
                    itemCount: NotificationManager.notifications.length,
                    separatorBuilder: (context, index) => SizedBox(height: 5),
                    itemBuilder: (context, index) {
                      final notification = NotificationManager.notifications[index];
                      return NotificationTile(notification);
                    },
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
