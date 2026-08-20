import 'package:ff_common/proto/tunnel.pbenum.dart';
import 'package:ff_common/util/protocol_type.dart';
import 'package:ff_common_widget/theme/fonts.dart';
import 'package:flutter/material.dart';

class ProtocolTypeChip extends StatelessWidget {
  final ProtocolType value;
  final String? prefix;
  final bool enabled;
  final double fontSize;

  const ProtocolTypeChip(
    this.value, {
    this.prefix,
    super.key,
    this.fontSize = 14,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    final color = enabled ? value.color : Colors.grey;
    return Container(
      decoration: BoxDecoration(
        color: color.withAlpha(70),
        borderRadius: BorderRadius.circular(3),
      ),
      padding: EdgeInsets.symmetric(
        vertical: 0,
        horizontal: 3.5,
      ),
      child: Text(
        '${prefix ?? ''}${value.name}',
        style: TextStyle(
          fontSize: fontSize,
          color: color,
          fontFamily: Fonts.JetBrainsMono,
          fontWeight: FontWeight.bold,
          wordSpacing: -4,
        ),
      ),
    );
  }
}
