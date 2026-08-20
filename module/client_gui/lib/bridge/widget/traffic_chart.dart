import 'package:ff_client_gui/bridge/traffic_recoder.dart';
import 'package:ff_common/traffic/direction.dart';
import 'package:ff_common/traffic/traffic_formatter.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class BridgeTrafficChartView extends StatelessWidget {
  final bool animate;
  final int maxTrafficSpeed;
  final DateTime startTime, endTime;
  final List<BridgeTrafficRecord> trafficRecords;

  BridgeTrafficChartView({
    this.animate = false,
    required this.startTime,
    required this.endTime,
    required this.maxTrafficSpeed,
    required this.trafficRecords,
    super.key,
  });

  late final charts = [
    (TrafficDirection.guestToHost, trafficRecords.map((r) => (r.guestToHostTraffic, r.timestamp)).nonNulls.toList()),
    (TrafficDirection.hostToGuest, trafficRecords.map((r) => (r.hostToGuestTraffic, r.timestamp)).toList()),
  ];

  @override
  Widget build(BuildContext context) {
    return LineChart(
      duration: animate ? Duration(milliseconds: 150) : Duration.zero,
      curve: Curves.easeOutQuart,
      LineChartData(
        lineBarsData: [
          // traffics
          for (final (direction, snapshots) in charts)
            LineChartBarData(
              spots: [
                // FlSpot(
                //   startTime.millisecondsSinceEpoch.toDouble(),
                //   0,
                // ),
                FlSpot(
                  (snapshots.first.$2.millisecondsSinceEpoch.toDouble() - 999) / 1000,
                  0,
                ),

                for (final (traffic, timestamp) in snapshots)
                  FlSpot(
                    timestamp.millisecondsSinceEpoch.toDouble() / 1000,
                    traffic.speedBytesPerSecond.toDouble(),
                  ),

                FlSpot(
                  (snapshots.last.$2.millisecondsSinceEpoch.toDouble() + 999) / 1000,
                  0,
                ),

                // FlSpot(
                //   currentTime.millisecondsSinceEpoch.toDouble(),
                //   0,
                // ),
              ],
              isCurved: true,
              curveSmoothness: 0.4,
              color: direction.color.withAlpha(200),
              barWidth: 1.3,
              dotData: FlDotData(show: false),
              belowBarData: BarAreaData(
                color: direction.color.withAlpha(50),
                show: true,
              ),
            ),
        ],
        minX: startTime.millisecondsSinceEpoch.toDouble() / 1000,
        maxX: endTime.millisecondsSinceEpoch.toDouble() / 1000,
        maxY: maxTrafficSpeed.toDouble(),
        lineTouchData: LineTouchData(
          enabled: false,
          touchTooltipData: LineTouchTooltipData(
            getTooltipItems: (spots) => spots.map(
              (spot) {
                final direction = charts[spot.barIndex].$1;
                return LineTooltipItem(
                  '${direction.name} : ${TrafficFormatter.formatSpeed(spot.y.toInt())}',
                  TextStyle(
                    color: direction.color,
                  ),
                );
              },
            ).toList(),
          ),
        ),
        titlesData: FlTitlesData(
          show: false,
        ),
        borderData: FlBorderData(
          show: false,
        ),
      ),
    );
  }
}
