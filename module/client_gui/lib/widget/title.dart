import 'package:flutter/material.dart';

class FastForwardTitle extends StatelessWidget {
  final Widget child;

  FastForwardTitle({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Center(child: Text('Fast Forward Client')),
        ),
        Expanded(
          child: Center(
            child: child,
          ),
        ),
      ],
    );
  }
}
