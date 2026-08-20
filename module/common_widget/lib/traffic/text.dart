import 'package:ff_common/proto/traffic.pb.dart';
import 'package:ff_common/traffic/direction.dart';
import 'package:ff_common/traffic/traffic_formatter.dart';
import 'package:ff_common_widget/theme/fonts.dart';
import 'package:flutter/material.dart';

class TrafficText extends StatelessWidget {
  final Widget? prefix;
  final TrafficSnapshot traffic;
  final double fontSize;
  final Color color;
  final bool showTotalOnly;
  final bool center;

  const TrafficText(
    this.traffic, {
    this.prefix,
    super.key,
    this.fontSize = 13,
    this.showTotalOnly = false,
    this.color = Colors.tealAccent,
    this.center = false,
  });

  TrafficText.direction(
    this.traffic, {
    required TrafficDirection direction,
    double iconSize = 14,
    this.fontSize = 13,
    this.showTotalOnly = false,
    this.center = false,
  }) : color = direction.color,
       prefix = Icon(
         direction.icon,
         size: iconSize,
         color: direction.color,
       );

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: center ? CrossAxisAlignment.center : CrossAxisAlignment.end,
      children: [
        if (!showTotalOnly)
          Row(
            spacing: 1,
            children: [
              if (prefix != null) prefix!,
              Text(
                TrafficFormatter.formatSpeed(traffic.speedBytesPerSecond),
                style: TextStyle(
                  color: color,
                  fontSize: fontSize,
                  fontWeight: FontWeight.w600,
                  fontFamily: Fonts.JetBrainsMono,
                  wordSpacing: -5,
                  letterSpacing: -0.3,
                ),
              ),
            ],
          ),
        Text(
          TrafficFormatter.formatBytes(traffic.totalBytes.toInt()),
          style: TextStyle(
            color: Colors.grey,
            fontSize: fontSize - 2,
            fontFamily: Fonts.JetBrainsMono,
            wordSpacing: -5,
            letterSpacing: -0.1,
          ),
        ),
      ],
    );
  }
}
