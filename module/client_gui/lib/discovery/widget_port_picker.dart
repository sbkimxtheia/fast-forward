import 'package:ff_client_gui/discovery/server_process/finder.dart';
import 'package:ff_client_gui/discovery/server_process/process.dart';
import 'package:ff_common_widget/container/light_box.dart';
import 'package:flutter/material.dart';

import 'server_kind.dart';

class LocalPortPicker extends StatefulWidget {
  final int? initialPort;
  final void Function(int) onPortSelected;

  const LocalPortPicker({
    super.key,
    required this.initialPort,
    required this.onPortSelected,
  });

  @override
  State<LocalPortPicker> createState() => _LocalPortPickerState();
}

class _LocalPortPickerState extends State<LocalPortPicker> {
  late final portTextEdit = TextEditingController(text: widget.initialPort?.toString() ?? '');

  // discovery
  late final processFinder = ServerProcessFinder.ofPlatform();
  Map<KnownServerKind, List<ServerProcessInfo>>? candidates;
  bool discovering = false;

  void startDiscovery() async {
    if (processFinder == null || discovering) return;

    setState(() {
      discovering = true;
    });

    final processes = await processFinder!.findServerProcesses();
    final results = KnownServerKind.findFromProcesses(processes);

    if (!mounted) return;
    setState(() {
      discovering = false;
      candidates = results;
    });
  }

  @override
  void initState() {
    super.initState();
    startDiscovery();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 10,
      children: [
        Expanded(
          child: Builder(
            builder: (context) {
              final candidates = this.candidates;
              return SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: 10,
                  children: [
                    ...KnownServerKind.values.map((kind) {
                      return LightBox(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          spacing: 10,
                          children: [
                            Row(
                              spacing: 5,
                              children: [
                                Image.asset('asset/server_kind/${kind.key}.png', width: 25),
                                Text(
                                  kind.name,
                                  style: TextStyle(
                                    fontSize: 18,
                                  ),
                                ),
                              ],
                            ),

                            if (processFinder != null)
                              AnimatedSize(
                                curve: Curves.easeOutQuart,
                                duration: Durations.short4,
                                child: Builder(
                                  builder: (context) {
                                    if (discovering) {
                                      return const Center(child: CircularProgressIndicator());
                                    }

                                    final processes = candidates?[kind] ?? [];

                                    if (processes.isEmpty) {
                                      return LightBox(
                                        child: Text('no process found'),
                                      );
                                    }

                                    return Column(
                                      spacing: 5,
                                      crossAxisAlignment: CrossAxisAlignment.stretch,
                                      children: [
                                        ...processes.map((proc) {
                                          return LightBox(
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              crossAxisAlignment: CrossAxisAlignment.center,
                                              children: [
                                                Text('${proc.port} (${proc.protocol})'),
                                                ElevatedButton(
                                                  child: Text('Select'),
                                                  onPressed: () => widget.onPortSelected(proc.port),
                                                ),
                                              ],
                                            ),
                                          );
                                        }),
                                      ],
                                    );
                                  },
                                ),
                              ),
                          ],
                        ),
                      );
                    }),
                  ],
                ),
              );
            },
          ),
        ),

        Column(
          spacing: 5,
          children: [
            SizedBox(
              height: 50,
              child: TextField(
                controller: portTextEdit,
                textAlign: TextAlign.center,
              ),
            ),
            ElevatedButton(
              child: Text('set'),
              onPressed: () {
                final text = portTextEdit.text.trim();
                final port = int.tryParse(text);
                if (port == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('invalid port: $text')),
                  );
                  return;
                }

                widget.onPortSelected(port);
              },
            ),
          ],
        ),
      ],
    );
  }
}
