import 'dart:ui';

import 'package:flutter/material.dart';

enum TrafficDirection{
  guestToHost(Colors.amberAccent, Icons.keyboard_double_arrow_down),
  hostToGuest(Colors.greenAccent, Icons.keyboard_double_arrow_up),
  ;
  final Color color;
  final IconData icon;

  const TrafficDirection(this.color, this.icon);
}