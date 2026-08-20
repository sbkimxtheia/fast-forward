import 'package:flutter/material.dart';

class Block extends StatelessWidget {
  final Widget label, body;
  final double? bodyHeight;

  const Block({
    super.key,
    required this.label,
    required this.body,
    this.bodyHeight,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 7,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        label,
        SizedBox(
          height: bodyHeight,
          child: body,
        ),
      ],
    );
  }
}
