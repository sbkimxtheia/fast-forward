import 'package:flutter/material.dart';

class BusyIndicator extends StatelessWidget {
  final String? task;

  const BusyIndicator({
    super.key,
    this.task,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 5,
        children: [
          CircularProgressIndicator(),
          if (task != null) Text(task!),
        ],
      ),
    );
  }
}
