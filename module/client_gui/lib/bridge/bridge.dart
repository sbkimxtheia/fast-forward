import 'dart:async';

import 'package:ff_common/proto/address.pb.dart';
import 'package:flutter/material.dart';

abstract class Bridge {


  final int id;
  final Address remoteAddress;
  final DateTime createTime = DateTime.now();

  @protected
  final Completer<bool> verificationCompleter = Completer();

  @protected
  Bridge({
    required this.id,
    required this.remoteAddress,
  });

  Future<bool> get verified => verificationCompleter.future;
  String get label;

  Duration uptime(DateTime now) => now.difference(createTime);

  Future<void> stop();
}
