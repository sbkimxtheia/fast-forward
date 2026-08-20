import 'package:flutter/material.dart';

class LabelSmall extends StatelessWidget {
  final IconData icon;
  final String text;

  const LabelSmall(this.text, this.icon, {super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 3,
      children: [
        Icon(
          icon,
          size: 14,
          color: Colors.grey,
        ),
        Text(
          text,
          style: TextStyle(
            color: Colors.grey,
            fontSize: 11,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
