import 'package:flutter/material.dart';

class CommonDialog extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;

  const CommonDialog({
    super.key,
    this.padding = const EdgeInsets.all(25),
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Container(
        padding: padding,
        constraints: BoxConstraints(
          maxWidth: 400,
          maxHeight: 600,
        ),
        child: child,
      ),
    );
  }
}
