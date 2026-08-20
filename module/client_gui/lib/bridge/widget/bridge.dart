import 'package:ff_client_gui/bridge/traffic_recoder.dart';
import 'package:ff_client_gui/bridge/widget/traffic_chart.dart';
import 'package:ff_client_gui/l10n/l10n.dart';
import 'package:ff_client_gui/tunnel/ip_cache.dart';
import 'package:ff_common/bridge/snapshot_extension.dart';
import 'package:ff_common/ip/ip.dart';
import 'package:ff_common/traffic/direction.dart';
import 'package:ff_client_gui/widget/address_text.dart';
import 'package:ff_common/proto/tunnel.pb.dart';
import 'package:ff_common/traffic/utils.dart';
import 'package:ff_common/tunnel/snapshot_extensions.dart';
import 'package:ff_common/util/duration.dart';
import 'package:ff_common_widget/builder/periodic.dart';
import 'package:ff_common_widget/container/light_box.dart';
import 'package:ff_common_widget/socket/protocol_type.dart';
import 'package:ff_common_widget/traffic/text.dart';
import 'package:flutter/material.dart';

class BridgeView extends StatelessWidget {
  final BridgeSnapshot bridge;
  final IpInfoCache? ipInfoCache;
  final bool mergeTraffic;
  final int snapshotTimestamp;
  final bool chartAnimation;
  final DateTime chartStartTime, chartEndTime;
  final BridgeTrafficRecorder? trafficRecorder;

  final int chartFastestTrafficSpeed;
  final Duration chartDuration;
  final double chartHeight;

  BridgeView(
    this.bridge, {
    super.key,
    required this.ipInfoCache,
    this.chartAnimation = false,
    required this.snapshotTimestamp,
    required this.chartStartTime,
    required this.chartDuration,
    required this.chartHeight,
    required this.chartEndTime,
    required this.chartFastestTrafficSpeed,
    this.trafficRecorder,
    this.mergeTraffic = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 5,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          spacing: 8,
          children: [
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 7,
                children: [
                  Row(
                    spacing: 10,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // address
                      Row(
                        spacing: 5,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          ProtocolTypeChip(
                            bridge.protocolType,
                            enabled: bridge.isActive,
                          ),
                          SizedBox(
                            width: ((3 * 4) + 3 + 1 + 5) * 8.6,
                            child: AddressText(
                              bridge.guestEndpoint,
                              fontSize: 14.5,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(
                        height: 15,
                        child: VerticalDivider(width: 1),
                      ),

                      Row(
                        spacing: 3,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.timelapse,
                            size: 14,
                            color: Colors.grey,
                          ),
                          Text(
                            bridge.uptime(snapshotTimestamp).formatAuto(),
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                            strutStyle: StrutStyle(
                              fontSize: 12,
                              forceStrutHeight: true,
                            ),
                          ),
                        ],
                      ),

                      if (ipInfoCache != null && ipInfoCache?.data != null)
                        Row(
                          spacing: 3,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.my_location,
                              size: 14,
                              color: Colors.grey,
                            ),
                            Text(
                              '${ipInfoCache!.data!.city}',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                              strutStyle: StrutStyle(
                                fontSize: 12,
                                forceStrutHeight: true,
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                  if (trafficRecorder != null) Divider(height: 0),
                ],
              ),
            ),

            AnimatedSize(
              duration: Durations.short3,
              curve: Curves.easeOutQuart,
              child: mergeTraffic
                  ? Tooltip(
                      message: context.l10n.trafficBridgeTotal,
                      child: TrafficText(
                        TrafficUtils.mergeSnapshots([
                          bridge.guestToHostTraffic,
                          bridge.hostToGuestTraffic,
                        ]),
                        color: Colors.orange,
                        showTotalOnly: !bridge.isActive,
                        prefix: Icon(
                          Icons.swap_vert,
                          size: 12,
                          color: Colors.orange,
                        ),
                      ),
                    )
                  : Row(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      spacing: 18,
                      children: [
                        Tooltip(
                          message: context.l10n.trafficDirectionGuestToHost,
                          child: TrafficText.direction(
                            bridge.guestToHostTraffic,
                            direction: TrafficDirection.guestToHost,
                            showTotalOnly: !bridge.isActive,
                          ),
                        ),
                        Tooltip(
                          message: context.l10n.trafficDirectionHostToGuest,
                          child: TrafficText.direction(
                            bridge.hostToGuestTraffic,
                            direction: TrafficDirection.hostToGuest,
                            showTotalOnly: !bridge.isActive,
                          ),
                        ),
                      ],
                    ),
            ),
          ],
        ),
        if (trafficRecorder != null)
          ClipRRect(
            borderRadius: BorderRadius.circular(3),
            child: AnimatedContainer(
              decoration: BoxDecoration(
                color: Colors.black.withAlpha(150),
                borderRadius: BorderRadius.circular(3),
              ),
              duration: Durations.short4,
              curve: Curves.easeOutQuart,
              height: chartHeight,
              child: BridgeTrafficChartView(
                startTime: chartStartTime,
                endTime: chartEndTime,
                animate: chartAnimation,
                maxTrafficSpeed: chartFastestTrafficSpeed,
                trafficRecords: trafficRecorder!.records,
              ),
            ),
          ),
      ],
    );
  }
}
