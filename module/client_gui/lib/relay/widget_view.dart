import 'package:ff_client_gui/relay/region.dart';
import 'package:flutter/material.dart';

import 'widget_region_ping.dart';

class RelayRegionView extends StatelessWidget {
  final RelayRegion? region;
  final double? distanceM;
  final void Function(int?)? onLatencyTested;

  const RelayRegionView(
    this.region, {
    super.key,
    this.distanceM,
    this.onLatencyTested,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      spacing: 10,
      children: [
        Row(
          spacing: 10,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(3),
              child: region != null
                  ? Image.network(
                      region!.imageUrl,
                      width: 35,
                    )
                  : Container(
                      width: 35,
                      height: 32 * (2 / 3),
                      color: Colors.grey,
                      alignment: Alignment.center,
                      child: Icon(Icons.question_mark, color: Colors.black),
                    ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  region?.name ?? '-',
                  style: TextStyle(
                    fontSize: 18,
                  ),
                ),
                if (distanceM != null)
                  Text(
                    '${((distanceM! ~/ 1000) ~/ 10) * 10} km',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ),
              ],
            ),
          ],
        ),
        if (region != null)
          RelayRegionLatencyView(
            region: region!,
            onLatencyTested: (l) {
              if (onLatencyTested != null) {
                onLatencyTested!(l);
              }
            },
          ),
      ],
    );
  }
}
