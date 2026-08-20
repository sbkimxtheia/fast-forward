import 'package:ff_client_gui/core.dart';
import 'package:ff_client_gui/discovery/widget_port_picker.dart';
import 'package:ff_client_gui/relay/region.dart';
import 'package:ff_client_gui/relay/region_list.dart';
import 'package:ff_client_gui/relay/widget_region_ping.dart';
import 'package:ff_client_gui/relay/widget_view.dart';
import 'package:ff_client_gui/tunnel/manager.dart';
import 'package:ff_client_gui/tunnel/widget/security_config_editor.dart';
import 'package:ff_common/proto/tunnel.pb.dart';
import 'package:ff_common/tunnel/security_config.dart';
import 'package:ff_common/util/iterable.dart';
import 'package:ff_common_widget/container/light_box.dart';
import 'package:ff_common_widget/dialog/common.dart';
import 'package:ff_common_widget/theme/fonts.dart';
import 'package:flutter/material.dart';

class LandingTunnelCreator extends StatefulWidget {
  const LandingTunnelCreator({
    super.key,
  });

  @override
  State<LandingTunnelCreator> createState() => _LandingTunnelCreatorState();
}

class _LandingTunnelCreatorState extends State<LandingTunnelCreator> {
  late final localPortTextEdit = TextEditingController(text: '25565');

  bool loadingRegions = false;
  RelayRegionList? regionList;
  final Map<String, int?> regionLatencies = {};

  String? selectedServerId;
  int? selectedPort = 25565;
  TunnelSecurityConfig securityConfig = TunnelSecurityConfig();

  void loadRegions() async {
    if (loadingRegions) return;

    setState(() {
      regionLatencies.clear();
      loadingRegions = true;
      regionList = null;
      selectedServerId = null;
    });

    final loadedRegions = await FastForwardClientCore.api.tryFetchRelayRegionList();
    if (loadedRegions == null) {
      setState(() {
        loadingRegions = false;
      });
      return;
    }
    setState(() {
      regionList = loadedRegions;
      selectedServerId = loadedRegions.regions.firstOrNull?.relayId;
      loadingRegions = false;
    });
  }

  void showPortPicker() async {
    final selectedPort = await showDialog(
      context: context,
      builder: (context) => CommonDialog(
        child: LocalPortPicker(
          initialPort: this.selectedPort,
          onPortSelected: (port) {
            Navigator.of(context).pop(port);
          },
        ),
      ),
    );

    if (selectedPort is! int) return;
    this.selectedPort = selectedPort;
    setState(() {});
  }

  void showSecurityConfigEditor() async {
    await showDialog(
      context: context,
      builder: (context) => CommonDialog(
        padding: EdgeInsets.only(
          left: 25,
          top: 25,
          right: 10,
          bottom: 25,
        ),
        child: SingleChildScrollView(
          padding: EdgeInsets.only(right: 15),
          child: TunnelSecurityConfigEditor(securityConfig),
        ),
      ),
    );
    setState(() {});
  }

  void showRegionPicker(RelayRegionList regionList) async {
    regionLatencies.clear();
    await showDialog(
      context: context,
      builder: (context) => CommonDialog(
        child: StatefulBuilder(
          builder: (context, setState) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 10,
              children: regionList.regions.map((region) {
                final distance = regionList.distances[region.relayId];
                final selectable = regionLatencies[region.relayId] != null;
                return AnimatedSize(
                  curve: Curves.easeOut,
                  duration: Durations.short4,
                  child: TextButton(
                    onPressed: !selectable
                        ? null
                        : () {
                            Navigator.of(context).pop();
                            selectedServerId = region.relayId;
                            this.setState(() {});
                          },
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: !selectable ? 10 : 15,
                        horizontal: 12,
                      ),
                      child: RelayRegionView(
                        region,
                        distanceM: distance,
                        onLatencyTested: (l) {
                          regionLatencies[region.relayId] = l;
                          setState(() {});
                          this.setState(() {});
                        },
                      ),
                    ),
                  ),
                );
              }).toList(),
            );
          },
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    loadRegions();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        spacing: 20,
        children: [
          IconButton(
            icon: Icon(Icons.power_settings_new),
            iconSize: 80,
            onPressed: selectedServerId == null
                ? null
                : () async {
                    final localPort = selectedPort;
                    if (localPort == null || localPort < 1 || localPort > 65535) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Invalid port number')),
                      );
                      return;
                    }
                    final created = await FFClientTunnelManager.createTunnelClient(
                      serverId: selectedServerId!,
                      localGamePort: localPort,
                      securityConfig: securityConfig,
                    );
                  },
          ),

          SizedBox(
            width: 350,
            child: Column(
              spacing: 15,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // region picker
                LightBox(
                  onTap: loadingRegions || this.regionList == null ? null : () => showRegionPicker(this.regionList!),
                  child: Builder(
                    builder: (context) {
                      if (loadingRegions) {
                        return Center(child: CircularProgressIndicator());
                      }

                      final regionList = this.regionList;
                      if (regionList == null) {
                        return Text('Failed to load regions');
                      }

                      final selectedRegion = selectedServerId == null
                          ? null
                          : regionList.regions.firstWhereOrNull((r) => r.relayId == selectedServerId!);

                      if (selectedRegion == null) {
                        return RelayRegionView(null);
                      }

                      final distance = regionList.distances[selectedRegion.relayId];

                      return RelayRegionView(
                        key: ValueKey(selectedServerId),
                        selectedRegion,
                        distanceM: distance,
                        onLatencyTested: (l) => setState(() {}),
                      );
                    },
                  ),
                ),

                // security config
                LightBox(
                  child: Text('${securityConfig.summary()}'),
                  onTap: showSecurityConfigEditor,
                ),

                // port picker
                LightBox(
                  height: 65,
                  onTap: showPortPicker,
                  child: Center(
                    child: selectedPort == null
                        ? Text('-')
                        : Text(
                            '${selectedPort}',
                            style: TextStyle(
                              fontSize: 17,
                              fontFamily: Fonts.JetBrainsMono,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
