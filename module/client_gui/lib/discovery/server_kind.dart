import 'package:ff_client_gui/discovery/server_candidate.dart';
import 'package:ff_client_gui/discovery/server_process/process.dart';

class KnownServerKind {
  final String key, name;
  final List<int>? defaultPorts;
  final bool Function(ServerProcessInfo) checkProcess;

  KnownServerKind({
    required this.key,
    required this.name,
    required this.defaultPorts,
    required this.checkProcess,
  });

  // static

  static final List<KnownServerKind> values = [
    KnownServerKind(
      key: 'minecraft',
      name: 'Minecraft',
      defaultPorts: [25565],
      checkProcess: (proc) {
        if (proc.protocol != 'TCP') return false; // ignore udp
        if (!proc.commandLine.toLowerCase().contains('java')) return false;
        if (!RegExp(r'paper|spigot|bukkit|purpur|sponge|forge|fabric|mohist|neoforge|server\.jar').hasMatch(proc.commandLine.toLowerCase())) return false;
        return true;
      },
    ),
    KnownServerKind(
      key: 'palworld',
      name: 'Palworld',
      defaultPorts: [8211],
      checkProcess: (proc) {
        if (proc.port == 27015) return false; // filter steam palworld query port
        if (proc.protocol != 'UDP') return false; // ignore tcp
        if (!proc.commandLine.toLowerCase().contains('palserver')) return false;
        return true;
      },
    ),
    // KnownServerKind(
    //   key: 'astroneer',
    //   name: 'Astroneer',
    //   defaultPorts: null,
    //   checkProcess: (proc) {
    //     if (!proc.commandLine.toLowerCase().contains('astroserver')) return false;
    //     return true;
    //   },
    // ),
    // KnownServerKind(
    //   key: 'ark',
    //   name: 'ARK: Survival Evolved',
    //   defaultPorts: [7777, 7778, 27015, 27016],
    //   checkProcess: (proc) {
    //     if (!proc.commandLine.toLowerCase().contains('arkserver')) return false;
    //     return true;
    //   },
    // ),
  ];

  static Map<KnownServerKind, List<ServerProcessInfo>> findFromProcesses(
    List<ServerProcessInfo> processes, [
    List<KnownServerKind>? kinds,
  ]) {
    kinds ??= values;

    final result = <KnownServerKind, List<ServerProcessInfo>>{};
    for (final kind in kinds) {
      final matches = processes.where(kind.checkProcess).toList(growable: false);
      if (matches.isNotEmpty) {
        result[kind] = matches;
      }
    }

    return result;
  }
}
