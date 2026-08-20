import 'dart:async';
import 'dart:math';

import 'package:ff_client_gui/bridge/bridge.dart';
import 'package:ff_client_gui/bridge/widget/traffic_chart.dart';
import 'package:ff_client_gui/core.dart';
import 'package:ff_client_gui/tunnel/client.dart';
import 'package:ff_client_gui/tunnel/widget/block.dart';
import 'package:ff_client_gui/widget/address_text.dart';
import 'package:ff_common/ip/ip.dart';
import 'package:ff_common/proto/ip.pb.dart';
import 'package:ff_common/proto/tunnel.pb.dart';
import 'package:ff_common/traffic/direction.dart';
import 'package:ff_common/traffic/traffic_formatter.dart';
import 'package:ff_common/traffic/utils.dart';
import 'package:ff_common/tunnel/security_config.dart';
import 'package:ff_common/tunnel/snapshot_extensions.dart';
import 'package:ff_common/util/datetime.dart';
import 'package:ff_common/util/iterable.dart';
import 'package:ff_common_widget/container/light_box.dart';
import 'package:ff_common_widget/label/small.dart';
import 'package:ff_common_widget/socket/protocol_type.dart';
import 'package:ff_common_widget/state/busy.dart';
import 'package:ff_common_widget/state/loadable.dart';
import 'package:ff_common_widget/theme/fonts.dart';
import 'package:ff_common_widget/traffic/text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:url_launcher/url_launcher_string.dart';

class BridgeDetailedView extends StatefulWidget {
  final int bridgeId;
  final BridgeSnapshot initialSnapshot;
  final TunnelHostClient client;
  final Widget Function(BridgeSnapshot? snapshot, Bridge? localBridge)? footerBuilder;

  BridgeDetailedView({
    super.key,
    required this.initialSnapshot,
    required this.bridgeId,
    required this.client,
    this.footerBuilder,
  });

  @override
  State<BridgeDetailedView> createState() => _BridgeDetailedViewState();
}

class _BridgeDetailedViewState extends State<BridgeDetailedView> {
  late final bridgeId = widget.bridgeId;
  late final initialSnapshot = widget.initialSnapshot;
  late final client = widget.client;

  late final mapController = MapController();

  StreamSubscription? clientStatusSub;

  final Loadable<IpInfo> ipInfo = Loadable();

  void _loadIpInfo() async {
    setState(() {
      ipInfo.setLoading();
    });

    final result = await FastForwardClientCore.api.tryGetIpInfo(initialSnapshot.guestEndpoint.host);

    setState(() {
      ipInfo.setDataOrError(result);
    });
  }

  @override
  void initState() {
    super.initState();
    _loadIpInfo();
  }

  @override
  void dispose() {
    clientStatusSub?.cancel();
    mapController.dispose();
    super.dispose();
  }

  final double spacing = 5;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: spacing,
      children: [
        Row(
          spacing: 7,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ProtocolTypeChip(
              initialSnapshot.protocolType,
              fontSize: 15,
            ),
            AddressText(
              initialSnapshot.guestEndpoint,
              fontSize: 15,
            ),
          ],
        ),
        Divider(),
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              spacing: spacing,
              children: [
                StreamBuilder(
                  stream: client.stateStream,
                  builder: (context, _) {
                    final snapshot = client.lastStatusSnapshot?.getBridgeSnapshot(bridgeId);
                    final recorder = client.bridgeTrafficRecorders[bridgeId];
                    final now = DateTime.now();

                    if (snapshot == null) {
                      return Center(child: Icon(Icons.warning));
                    }

                    final localBridge = client.bridges.where((b) => b.id == widget.bridgeId).firstOrNull;

                    return Column(
                      spacing: spacing,
                      children: [
                        // time
                        LightBox(
                          child: Block(
                            label: LabelSmall('time', Icons.timelapse),
                            body: Text(
                              '${DateTime.fromMillisecondsSinceEpoch(snapshot.startTime.toInt()).formatMMDDHHMMSS()} ~ ${snapshot.hasExitData() ? DateTime.fromMillisecondsSinceEpoch(snapshot.exitData.timestamp.toInt()).formatMMDDHHMMSS() : ''}',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ),

                        // chart
                        LightBox(
                          child: Block(
                            label: LabelSmall('traffic', Icons.monitor_heart),
                            body: Column(
                              spacing: 10,
                              children: [
                                if (recorder != null)
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(5),
                                    child: Container(
                                      height: 60,
                                      decoration: BoxDecoration(
                                        color: Colors.black,
                                      ),
                                      child: Stack(
                                        children: [
                                          BridgeTrafficChartView(
                                            startTime: now.subtract(client.bridgeTrafficRecordRetentionDuration).add(Duration(seconds: 1)),
                                            endTime: now.subtract(Duration(seconds: 1)),
                                            maxTrafficSpeed: max((client.fastestBridgeTrafficSpeed * 1.15).toInt(), 1024),
                                            trafficRecords: recorder.records,
                                          ),
                                          Positioned(
                                            bottom: 5,
                                            right: 5,
                                            child: Text(
                                              '~ ${TrafficFormatter.formatSpeed(client.fastestBridgeTrafficSpeed)}',
                                              style: TextStyle(
                                                fontSize: 12,
                                                color: Colors.grey,
                                                fontFamily: Fonts.JetBrainsMono,
                                                wordSpacing: -1,
                                                letterSpacing: -0.5,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                Row(
                                  spacing: 15,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Row(
                                      children: [
                                        Text(
                                          TrafficFormatter.formatBytes(
                                            TrafficUtils.mergeSnapshots([
                                              snapshot.guestToHostTraffic,
                                              snapshot.hostToGuestTraffic,
                                            ]).totalBytes.toInt(),
                                          ),
                                          style: TextStyle(
                                            fontFamily: Fonts.JetBrainsMono,
                                            fontSize: 15,
                                            letterSpacing: -0.4,
                                            wordSpacing: -3,
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(
                                      height: 25,
                                      child: VerticalDivider(),
                                    ),
                                    TrafficText.direction(
                                      snapshot.guestToHostTraffic,
                                      direction: TrafficDirection.guestToHost,
                                      center: true,
                                    ),
                                    TrafficText.direction(
                                      snapshot.hostToGuestTraffic,
                                      direction: TrafficDirection.hostToGuest,
                                      center: true,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
                // map
                if (ipInfo.loading || ipInfo.data != null)
                  LightBox(
                    child: Block(
                      label: LabelSmall('location', Icons.location_on),
                      body: Builder(
                        builder: (context) {
                          if (ipInfo.loading) {
                            return Center(
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: BusyIndicator(),
                              ),
                            );
                          }

                          final info = ipInfo.data!;
                          return Column(
                            spacing: 7,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(5),
                                child: SizedBox(
                                  height: 175,
                                  child: Stack(
                                    children: [
                                      FlutterMap(
                                        mapController: mapController,
                                        options: MapOptions(
                                          initialCenter: LatLng(info.lat, info.lon),
                                          initialZoom: 6,
                                          interactionOptions: InteractionOptions(
                                            flags: 0,
                                          ),
                                          onTap: (_, __) => launchUrlString(info.webMapUrl()),
                                        ),
                                        children: [
                                          TileLayer(
                                            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                                            userAgentPackageName: 'kr.sbxt.xtheia.fast_forward',
                                          ),
                                          MarkerLayer(
                                            markers: [
                                              Marker(
                                                point: LatLng(info.lat, info.lon),
                                                width: 30,
                                                height: 30,
                                                child: Icon(
                                                  Icons.circle_outlined,
                                                  color: Colors.redAccent,
                                                  size: 32,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                      Positioned(
                                        bottom: 5,
                                        right: 5,
                                        child: Container(
                                          padding: EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                                          decoration: BoxDecoration(
                                            color: Colors.black.withAlpha(190),
                                            borderRadius: BorderRadius.circular(2),
                                          ),
                                          child: Text(
                                            '${info.lat.toStringAsFixed(2)}, ${info.lon.toStringAsFixed(2)}',
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: Colors.white,
                                              fontFamily: Fonts.JetBrainsMono,
                                              wordSpacing: -5,
                                              letterSpacing: -0.3,
                                            ),
                                          ),
                                        ),
                                      ),
                                      Positioned(
                                        top: 5,
                                        left: 5,
                                        child: Container(
                                          padding: EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                                          decoration: BoxDecoration(
                                            color: Colors.black.withAlpha(190),
                                            borderRadius: BorderRadius.circular(2),
                                          ),
                                          child: Row(
                                            spacing: 5,
                                            children: [
                                              ClipRRect(
                                                borderRadius: BorderRadius.circular(2),
                                                child: Image.network(
                                                  info.countryFlagImageUrl(),
                                                  height: 16,
                                                ),
                                              ),
                                              Row(
                                                spacing: 7,
                                                crossAxisAlignment: CrossAxisAlignment.end,
                                                children: [
                                                  Text(
                                                    '${info.city}',
                                                    style: TextStyle(
                                                      fontSize: 15,
                                                      fontWeight: FontWeight.w600,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              LightBox(
                                padding: EdgeInsets.all(6),
                                withBorder: false,
                                child: Row(
                                  spacing: 5,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.info_outline,
                                      size: 20,
                                      color: Colors.grey,
                                    ),
                                    Row(
                                      spacing: 7,
                                      crossAxisAlignment: CrossAxisAlignment.end,
                                      children: [
                                        Text(
                                          '${info.isp}',
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        Text(
                                          '${info.as}',
                                          style: TextStyle(
                                            fontSize: 13,
                                            color: Colors.grey,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
        if (widget.footerBuilder != null)
          StreamBuilder(
            stream: client.stateStream,
            builder: (context, asyncSnapshot) {
              final snapshot = client.lastStatusSnapshot?.getBridgeSnapshot(bridgeId);
              final localBridge = client.bridges.where((b) => b.id == widget.bridgeId).firstOrNull;
              return widget.footerBuilder!(snapshot, localBridge);
            },
          ),
      ],
    );
  }
}
