import 'package:ff_client_gui/notification/manager.dart';
import 'package:flutter/material.dart';

class NotificationsButton extends StatefulWidget {
  final void Function() onTap;

  NotificationsButton({
    super.key,
    required this.onTap,
  });

  @override
  State<NotificationsButton> createState() => _NotificationsButtonState();
}

class _NotificationsButtonState extends State<NotificationsButton> {
  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: NotificationManager.stateStream,
      builder: (context, asyncSnapshot) {
        final notifications = NotificationManager.notifications;
        final unreadNotifications = notifications.where((n) => n.readTime == null).toList();
        return IconButton(
          icon: const Icon(Icons.notifications),
          color: unreadNotifications.isEmpty ? Colors.grey : null,
          onPressed: widget.onTap,
        );
      }
    );
  }
}
