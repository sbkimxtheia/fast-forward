import 'package:flutter/material.dart';

class PeriodicBuilder extends StatefulWidget {
  final Duration duration;
  final Widget Function(BuildContext context) builder;

  const PeriodicBuilder({
    super.key,
    this.duration = const Duration(seconds: 1),
    required this.builder,
  });

  @override
  State<PeriodicBuilder> createState() => _PeriodicBuilderState();
}

class _PeriodicBuilderState extends State<PeriodicBuilder> {

  late final stream = Stream.periodic(widget.duration);

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: stream,
      builder: (context, snapshot) {
        return widget.builder(context);
      },
    );
  }
}
