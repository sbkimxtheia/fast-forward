import 'package:ff_client_gui/core.dart';
import 'package:ff_client_gui/notification/widget/button.dart';
import 'package:ff_client_gui/notification/widget/list.dart';
import 'package:ff_client_gui/tunnel/manager.dart';
import 'package:ff_client_gui/tunnel/widget/client.dart';
import 'package:ff_client_gui/tunnel/widget/widget_landing_creator.dart';
import 'package:ff_common_widget/container/light_box.dart';
import 'package:ff_common_widget/dialog/common.dart';
import 'package:flutter/material.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _FastForwardClientGuiAppMainScreenState();
}

class _FastForwardClientGuiAppMainScreenState extends State<MainScreen> {
  bool hide = false;

  void showNewTunnelCreator() async {
    await showDialog(
      context: context,
      builder: (context) => CommonDialog(
        child: LandingTunnelCreator(),
      ),
    );
  }

  void showNotifications() async {
    await showDialog(
      context: context,
      builder: (context) => CommonDialog(
        child: NotificationsWidget(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.menu),
          onPressed: () {
            setState(() {
              hide = !hide;
            });
          },
        ),
        title: Text(
          'v${FastForwardClientCore.version}',
        ),
        actions: [
          NotificationsButton(onTap: showNotifications),
        ],
      ),
      body: hide
          ? Text('hi?')
          : StreamBuilder(
              stream: FFClientTunnelManager.stateStream,
              builder: (context, snapshot) {
                if (FFClientTunnelManager.isBusy) {
                  return Center(
                    child: CircularProgressIndicator(),
                  );
                }

                final clients = FFClientTunnelManager.tunnelClients;
                final clientsCount = clients.length;

                if (clientsCount == 0) {
                  return LandingTunnelCreator();
                }

                return Padding(
                  padding: const EdgeInsets.all(25),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: 12.5,
                    children: [
                      Expanded(
                        child: Builder(
                          builder: (context) {
                            if (clientsCount == 1) {
                              return LightBox(
                                child: TunnelHostClientTile(
                                  client: clients[0],
                                ),
                              );
                            }

                            return Column(
                              spacing: 12.5,
                              children: clients
                                  .map(
                                    (c) => Expanded(
                                      child: LightBox(
                                        child: SingleChildScrollView(
                                          child: TunnelHostClientTile(
                                            client: c,
                                          ),
                                        ),
                                      ),
                                    ),
                                  )
                                  .toList(growable: false),
                            );
                          },
                        ),
                      ),
                      Divider(height: 0),
                      ElevatedButton(
                        child: Text('new'),
                        onPressed: showNewTunnelCreator,
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
