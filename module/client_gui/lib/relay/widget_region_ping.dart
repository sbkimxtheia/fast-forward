import 'package:ff_client_gui/relay/region.dart';
import 'package:flutter/material.dart';

class RelayRegionLatencyView extends StatefulWidget {
  final RelayRegion region;
  final double iconSize;
  final void Function(int?) onLatencyTested;

  const RelayRegionLatencyView({
    required this.region,
    super.key,
    this.iconSize = 24,
    required this.onLatencyTested,
  });

  @override
  State<RelayRegionLatencyView> createState() => _RelayRegionLatencyViewState();
}

class _RelayRegionLatencyViewState extends State<RelayRegionLatencyView> {
  bool loading = false;
  int? latency;

  void test() async {
    if (loading) return;

    setState(() {
      loading = true;
      this.latency = null;
    });

    final latency = await widget.region.ping();
    if (!mounted) return;
    setState(() {
      this.latency = latency;
      loading = false;
    });
    widget.onLatencyTested(latency);
  }

  @override
  void initState() {
    super.initState();
    test();
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return SizedBox.square(
        dimension: 25,
        child: CircularProgressIndicator(),
      );
    }
    final latency = this.latency;
    if (latency == null) {
      return Icon(
        Icons.signal_cellular_nodata,
        size: widget.iconSize,
        color: Colors.grey,
      );
    }
    return Column(
      children: [
        Text('${latency ?? '?'}ms'),
      ],
    );
  }
}
