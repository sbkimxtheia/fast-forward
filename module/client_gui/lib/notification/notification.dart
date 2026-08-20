import 'dart:core';

import 'package:ff_client_gui/notification/manager.dart';
import 'package:ff_client_gui/notification/type.dart';
import 'package:flutter/material.dart';

class Notification {
  static int _idCounter = 0;

  final int id = _idCounter++;
  final DateTime createdTime = DateTime.now();
  final String title;
  final String? body;
  DateTime? _readTime;

  Notification({
    required this.title,
    required this.body,
  });

  DateTime? get readTime => _readTime;



  void markAsRead() {
    if (_readTime != null) {
      return;
    }
    _readTime = DateTime.now();
  }

  Future<void> showNative() async {
    await NotificationManager.showNativeNotifcation(
      id: id,
      title: title,
      body: body,
    );
  }
}
