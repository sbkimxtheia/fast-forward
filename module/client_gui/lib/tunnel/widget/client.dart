import 'dart:async';
import 'dart:math';

import 'package:ff_client_gui/bridge/widget/bridge_detailed.dart';
import 'package:ff_client_gui/relay/widget_view.dart';
import 'package:ff_common/bridge/snapshot_extension.dart';
import 'package:ff_common/traffic/direction.dart';
import 'package:ff_client_gui/tunnel/client.dart';
import 'package:ff_client_gui/tunnel/widget/block.dart';
import 'package:ff_client_gui/tunnel/widget/security_config_editor.dart';
import 'package:ff_common/proto/tunnel.pb.dart';
import 'package:ff_common/traffic/traffic_formatter.dart';
import 'package:ff_common/tunnel/security_config.dart';
import 'package:ff_common/tunnel/snapshot_extensions.dart';
import 'package:ff_client_gui/bridge/widget/bridge.dart';
import 'package:ff_common/util/duration.dart';
import 'package:ff_common_widget/builder/periodic.dart';
import 'package:ff_common_widget/container/light_box.dart';
import 'package:ff_common_widget/dialog/common.dart';
import 'package:ff_common_widget/label/small.dart';
import 'package:ff_common_widget/state/busy.dart';
import 'package:ff_common_widget/theme/fonts.dart';
import 'package:ff_common_widget/theme/text_styles.dart';
import 'package:ff_common_widget/traffic/text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class TunnelHostClientTile extends StatefulWidget {
  final TunnelHostClient client;

  const TunnelHostClientTile({
    super.key,
    required this.client,
  });

  @override
  State<TunnelHostClientTile> createState() => _TunnelHostClientTileState();
}

class _TunnelHostClientTileState extends State<TunnelHostClientTile> with SingleTickerProviderStateMixin {
  late final client = widget.client;
  StreamSubscription? clientStateSubscription;
  AnimationController? chartAnimationController;

  late final nowFixed = DateTime.now();
  late DateTime now = nowFixed.copyWith();

  late final currentTimeStreamController = StreamController<DateTime>.broadcast();
  late final currentTimeStream = currentTimeStreamController.stream;

  int? hoveringBridgeId;

  void showBridgeDetails(BridgeSnapshot initialSnapshot) async {
    showDialog(
      context: context,
      builder: (context) => CommonDialog(
        child: BridgeDetailedView(
          bridgeId: initialSnapshot.id,
          initialSnapshot: initialSnapshot,
          client: client,
          footerBuilder: (snapshot, localBridge) {
            final isServerBridgeExit = snapshot == null || snapshot.hasExitData();
            final isLocalBridgeExit = localBridge == null;
            if (isServerBridgeExit && isLocalBridgeExit) {
              return SizedBox.shrink();
            }

            if (isServerBridgeExit & !isLocalBridgeExit) {
              // todo..?
            }

            return Row(
              spacing: 10,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                ElevatedButton(
                  child: Text('stop and ban'),
                  onPressed: localBridge == null ? null : () => onBridgeStopButton(initialSnapshot, true),
                ),
                ElevatedButton(
                  child: Text('stop'),
                  onPressed: localBridge == null ? null : () => onBridgeStopButton(initialSnapshot, false),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  void onBridgeStopButton(BridgeSnapshot initialSnapshot, bool banHostAlso) async {
    final confirmed = await confirmBridgeStop(initialSnapshot, banHostAlso);
    if (confirmed == null || !confirmed) {
      return;
    }

    client.tryStopBridge(initialSnapshot.id, banHostAlso);

    //
    // if (confirmed == _BridgeStopPolicy.stopAndBanHost) {
    //   final clone = client.securityConfig?.cloneInstance();
    //   if (clone != null) {
    //     clone.blacklist.add(localBridge.remoteAddress.host);
    //     client.sendSecurityConfigUpdate(clone);
    //   }
    // }
  }

  Future<bool?> confirmBridgeStop(BridgeSnapshot bridge, bool banHostAlso) async {
    return await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('stop bridge'),
          content: Text('do you want to stop this bridge?'),
          actions: [
            TextButton(
              child: Text('cancel'),
              onPressed: () => Navigator.of(context).pop(false),
            ),
            TextButton(
              child: Text('stop'),
              onPressed: () => Navigator.of(context).pop(true),
            ),
          ],
        );
      },
    );
  }

  void showBridges() async {}

  void showSecurityConfigEditor() async {
    final config = client.securityConfig?.cloneInstance();
    if (config == null) return;

    final newConfig = await showDialog(
      context: context,
      builder: (c) => CommonDialog(
        padding: EdgeInsets.only(
          left: 25,
          top: 25,
          right: 10,
          bottom: 25,
        ),
        child: Column(
          spacing: 5,
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.only(right: 15),
                child: TunnelSecurityConfigEditor(config),
              ),
            ),
            Row(
              children: [
                ElevatedButton(
                  child: Text('cancel'),
                  onPressed: () => Navigator.pop(context, null),
                ),
                ElevatedButton(
                  child: Text('apply'),
                  onPressed: () => Navigator.pop(context, config),
                ),
              ],
            ),
          ],
        ),
      ),
    );

    if (newConfig is! TunnelSecurityConfig) return;

    final sent = await client.sendSecurityConfigUpdate(newConfig);
  }

  void onAnimationTick() {
    now = nowFixed.add(chartAnimationController!.lastElapsedDuration ?? Duration.zero);
    currentTimeStreamController.add(now);
  }

  @override
  void initState() {
    super.initState();

    clientStateSubscription = client.stateStream.listen((_) {
      setState(() {
        now = DateTime.now();
      });
      currentTimeStreamController.add(now);
    });

    chartAnimationController = AnimationController(vsync: this, duration: Duration(seconds: 1));
    chartAnimationController!.addListener(onAnimationTick);
    chartAnimationController!.repeat();
  }

  @override
  void dispose() {
    currentTimeStreamController?.close();
    chartAnimationController?.dispose();
    clientStateSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;
    final palette = context.palette;
    final status = client.lastStatusSnapshot;
    final endData = client.endData;

    if (endData != null) {
      // TODO
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('end'),
          if (endData.disposing) BusyIndicator(task: 'disposing'),
        ],
      );
    }

    if (!client.connected || status == null) {
      return Center(child: CircularProgressIndicator());
    }

    final securityConfig = client.securityConfig;

    if (status.hasEndData()) {
      final endData = status.endData;
      if (endData.disposing) {
        return BusyIndicator(task: 'disposing');
      }

      return Text('end');
    }

    final blocks = <Widget>[
      // info
      Block(
        label: LabelSmall('main', Icons.info),
        body: Column(
          spacing: 5,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              spacing: 5,
              children: [
                Expanded(
                  child: LightBox(
                    withBorder: false,
                    child: Row(
                      children: [
                        // address
                        Expanded(
                          child: Center(
                            child: SelectableText(
                              '${client.region.address}:${client.guestPort}',
                              style: TextStyle(
                                fontFamily: Fonts.JetBrainsMono,
                                fontSize: 16,
                                letterSpacing: -0.1,
                                wordSpacing: -1,
                              ),
                            ),
                          ),
                        ),
                        IconButton(
                          icon: Icon(Icons.copy),
                          iconSize: 18,
                          onPressed: () async {
                            await Clipboard.setData(ClipboardData(text: '${client.region.address}:${client.guestPort}'));
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                Row(
                  spacing: 10,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.close),
                      color: palette.danger,
                      onPressed: () => client.stop(),
                    ),
                  ],
                ),
              ],
            ),
            Row(
              spacing: 5,
              children: [
                Expanded(
                  child: LightBox(
                    withBorder: false,
                    child: Center(
                      child: PeriodicBuilder(
                        builder: (context) {
                          return Text(
                            '${client.uptime().formatAuto()}',
                            style: TextStyle(),
                          );
                        },
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: LightBox(
                    withBorder: false,
                    child: Row(
                      spacing: 5,
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(3),
                          child: Image.network(
                            client.region.imageUrl,
                            height: 18,
                          ),
                        ),
                        Text(
                          '${client.region.name}',
                          style: TextStyle(
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),

      // traffic
      if (status != null)
        Block(
          label: LabelSmall('traffic', Icons.traffic),
          bodyHeight: 60,
          body: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 7,
            children: [
              Expanded(
                flex: 60,
                child: LightBox(
                  withBorder: false,
                  child: Row(
                    spacing: 30,
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        spacing: 5,
                        children: [
                          Icon(Icons.network_check, size: 18),
                          Text(
                            TrafficFormatter.formatBytes(status.totalTraffic.totalBytes.toInt()),
                            style: TextStyle(
                              fontFamily: Fonts.JetBrainsMono,
                              letterSpacing: -0.4,
                              wordSpacing: -4,
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                      VerticalDivider(),
                      TrafficText.direction(
                        status.totalGuestToHostTraffic,
                        direction: TrafficDirection.guestToHost,
                        fontSize: 14,
                        center: true,
                        iconSize: 16,
                      ),
                      TrafficText.direction(
                        status.totalHostToGuestTraffic,
                        direction: TrafficDirection.hostToGuest,
                        fontSize: 14,
                        iconSize: 16,
                        center: true,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),

      // bridges
      if (status != null)
        Block(
          label: LabelSmall('bridges', Icons.link),
          body: Column(
            spacing: 7,
            children: [
              LightBox(
                withBorder: false,
                padding: EdgeInsets.symmetric(
                  vertical: 5,
                  horizontal: 5,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  spacing: 10,
                  children: [
                    Row(
                      spacing: 5,
                      children: [
                        InkWell(
                          onTap: showBridges,
                          borderRadius: BorderRadius.circular(5),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 8),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              spacing: 15,
                              children: [
                                ...[
                                  (Icons.link, Colors.greenAccent, 'active bridges', status.bridges.length),
                                  (Icons.link, Colors.grey, 'inactive bridge', status.inactiveBridges.length),
                                  (Icons.link_off, Colors.redAccent, 'rejected connections', client.rejectedConnections.length),
                                ].map((items) {
                                  final (icon, color, label, value) = items;
                                  return Tooltip(
                                    message: label,
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      spacing: 3,
                                      children: [
                                        Icon(icon, size: 20, color: color),
                                        Text(
                                          value.toString().padLeft(2, '0'),
                                          style: TextStyle(
                                            // fontFamily: Fonts.JetBrainsMono,
                                            // letterSpacing: -0.4,
                                            // wordSpacing: -4,
                                            fontWeight: FontWeight.w500,
                                            fontSize: 16,
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                }),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 6),
                      child: Row(
                        spacing: 8,
                        children: [
                          IconButton(
                            icon: Icon(Icons.settings),
                            iconSize: 18,
                            visualDensity: VisualDensity.compact,
                            style: IconButton.styleFrom(
                              minimumSize: Size.square(30),
                            ),
                            padding: EdgeInsets.zero,
                            onPressed: securityConfig == null ? null : showSecurityConfigEditor,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              StreamBuilder(
                stream: currentTimeStream,
                builder: (context, _) {
                  final bridges = [
                    ...status.bridges,
                    ...status.inactiveBridges,
                  ];
                  if (bridges.isEmpty) {
                    return LightBox(
                      withBorder: false,
                      child: Center(child: Text('empty')),
                    );
                  }

                  final currentTime = now;
                  final bridgeChartEndTime = currentTime.subtract(Duration(milliseconds: 1100));
                  final bridgeChartStartTime = bridgeChartEndTime
                      .subtract(client.bridgeTrafficRecordRetentionDuration)
                      .add(Duration(milliseconds: 21000));

                  return ListView.separated(
                    shrinkWrap: true,
                    itemCount: bridges.length,
                    separatorBuilder: (c, i) => SizedBox(height: 7),
                    itemBuilder: (context, index) {
                      final bridge = bridges[index];
                      final recorder = client.bridgeTrafficRecorders[bridge.id];
                      final hovering = hoveringBridgeId == bridge.id;
                      final ipInfoCache = client.ipInfoCaches[bridge.guestEndpoint.host];
                      return InkWell(
                        onTap: () => showBridgeDetails(bridge),
                        borderRadius: BorderRadius.circular(5),
                        onHover: (h) {
                          if (h) {
                            setState(() {
                              hoveringBridgeId = bridge.id;
                            });
                          } else if (hoveringBridgeId == bridge.id) {
                            setState(() {
                              hoveringBridgeId = null;
                            });
                          }
                        },
                        child: LightBox(
                          padding: EdgeInsets.symmetric(horizontal: 10, vertical: bridge.isActive ? 10 : 6),
                          withBorder: false,
                          child: BridgeView(
                            bridge,
                            ipInfoCache: ipInfoCache,
                            snapshotTimestamp: status.timestamp.toInt(),
                            chartAnimation: false,
                            chartStartTime: bridgeChartStartTime,
                            chartEndTime: bridgeChartEndTime,
                            chartDuration: client.bridgeTrafficRecordRetentionDuration,
                            chartFastestTrafficSpeed: max((client.fastestBridgeTrafficSpeed * 1.2).toInt(), 1024),
                            mergeTraffic: !bridge.isActive,
                            chartHeight: (bridge.isActive ? 32 : 18) + (hovering ? 18 : 0),
                            trafficRecorder: recorder != null && recorder.lastRecordTime?.isBefore(bridgeChartStartTime) == true
                                ? null
                                : recorder,
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
    ];

    return ListView.separated(
      separatorBuilder: (c, i) => Divider(height: 25),
      shrinkWrap: true,
      itemCount: blocks.length,
      itemBuilder: (context, index) => blocks[index],
    );
  }
}

enum _BridgeStopPolicy {
  stop,
  stopAndBanHost,
}
