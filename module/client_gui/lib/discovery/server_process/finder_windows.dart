import 'dart:io';

import 'package:ff_client_gui/discovery/server_process/process.dart';
import 'package:ff_common/logging/logger.dart';
import 'package:flutter/material.dart';

import 'finder.dart';

class ServerProcessFinderWindows implements ServerProcessFinder {
  final logger = Logger('proc-finder');

  ServerProcessFinderWindows();
            
  @override
  Future<List<ServerProcessInfo>> findServerProcesses() async {
    logger.info('gathering listening sockets ...');
    final listenSockets = await _listListeningSockets();
    logger.info('found ${listenSockets.length} listening sockets');

    logger.info('gathering process names by pid ...');
    final processNameByPid = await _listProcessNamesByPid();
    logger.info('gathered process names for ${processNameByPid.length} pids');

    logger.info('gathering command lines by pid ...');
    final commandLineByPid = await _listCommandLinesByPid();
    logger.info('gathered command lines for ${commandLineByPid.length} pids');

    final processes = <ServerProcessInfo>[];
    for (final socket in listenSockets) {
      final processName = processNameByPid[socket.pid];
      final commandLine = commandLineByPid[socket.pid];

      if (processName == null) continue;
      if (commandLine == null) continue;

      processes.add(
        ServerProcessInfo(
          port: socket.port,
          pid: socket.pid,
          name: processName,
          protocol: socket.protocol,
          commandLine: commandLine,
        ),
      );
    }

    logger.info('built ${processes.length} server processes from listening sockets');
    return processes;
  }

  Future<Map<int, String>> _listProcessNamesByPid() async {
    final tasklistResult = await Process.run(
      'tasklist',
      const ['/FO', 'CSV', '/NH'],
      runInShell: true,
    );

    if (tasklistResult.exitCode != 0) {
      return const {};
    }

    final map = <int, String>{};
    final lines = tasklistResult.stdout.toString().split(RegExp(r'\r?\n'));

    for (final line in lines) {
      final text = line.trim();
      if (text.isEmpty) {
        continue;
      }

      final columns = _parseCsvLine(text);
      if (columns.length < 2) {
        continue;
      }

      final imageName = columns[0].trim();
      final pid = int.tryParse(columns[1].replaceAll(',', '').trim());
      if (pid == null) {
        continue;
      }

      map[pid] = imageName;
    }

    return map;
  }

  Future<Map<int, String>> _listCommandLinesByPid() async {
    final script =
        'Get-CimInstance Win32_Process -ErrorAction SilentlyContinue | '
        'Select-Object ProcessId, CommandLine | ConvertTo-Csv -NoTypeInformation';

    final result = await Process.run(
      'powershell',
      ['-NoProfile', '-Command', script],
      runInShell: true,
    );

    if (result.exitCode != 0) {
      return const {};
    }

    final output = result.stdout.toString();
    if (output.trim().isEmpty) {
      return const {};
    }

    final map = <int, String>{};
    final lines = output.split(RegExp(r'\r?\n'));
    for (final line in lines.skip(1)) {
      final text = line.trim();
      if (text.isEmpty) {
        continue;
      }

      final columns = _parseCsvLine(text);
      if (columns.length < 2) {
        continue;
      }

      final pid = int.tryParse(columns[0].trim());
      if (pid == null) {
        continue;
      }

      final commandLine = columns[1].trim();
      if (commandLine.isEmpty) {
        continue;
      }

      map[pid] = commandLine;
    }

    return map;
  }

  List<String> _parseCsvLine(String line) {
    final result = <String>[];
    final current = StringBuffer();
    var inQuotes = false;

    for (var i = 0; i < line.length; i++) {
      final char = line[i];

      if (char == '"') {
        if (inQuotes && i + 1 < line.length && line[i + 1] == '"') {
          current.write('"');
          i++;
          continue;
        }
        inQuotes = !inQuotes;
        continue;
      }

      if (char == ',' && !inQuotes) {
        result.add(current.toString());
        current.clear();
        continue;
      }

      current.write(char);
    }

    result.add(current.toString());
    return result;
  }

  Future<List<_ListeningSocket>> _listListeningSockets() async {
    logger.info('listing listening sockets with netstat');
    final netstatResult = await Process.run(
      'netstat',
      const ['-ano'],
      runInShell: true,
    );

    if (netstatResult.exitCode != 0) {
      logger.error('netstat failed with exit code ${netstatResult.exitCode}: ${netstatResult.stderr}');
      throw Exception('failed to execute netstat: ${netstatResult.stderr}'.trim());
    }

    final stdout = netstatResult.stdout.toString();
    final lines = stdout.split(RegExp(r'\r?\n'));
    logger.info('netstat output has ${lines.length} lines, parsing for listening sockets');

    final sockets = <_ListeningSocket>[];
    for (final line in lines) {
      if (!line.contains('TCP') && !line.contains('UDP')) {
        // skip header line
        continue;
      }

      final trimmedLine = line.trim();
      final split = trimmedLine.split(RegExp(r'\s+'));
      if (split.length < 4) {
        // not enough columns for a valid netstat line
        continue;
      }

      final protocol = split[0].toUpperCase();
      if (!((protocol == 'TCP' && split.length == 5) || (protocol == 'UDP' && split.length == 4))) {
        // unexpected column count for TCP or UDP line
        continue;
      }

      final localEndpoint = split[1];
      final remoteEndpoint = split[2];
      final state = protocol == 'TCP' ? split[3].toUpperCase() : null;
      final pid = int.parse(protocol == 'TCP' ? split[4] : split[3]);

      if (localEndpoint.startsWith('[')) {
        // ignore ipv6
        continue;
      }

      if (!localEndpoint.contains('0.0.0.0')) {
        // ignore non-listening sockets
        continue;
      }

      if (state != null && state != 'LISTENING') {
        // ignore non-listening TCP sockets
        continue;
      }

      final port = _extractPort(localEndpoint);
      if (port == null || port < 1 || port > 65535) {
        continue;
      }

      sockets.add(_ListeningSocket(port: port, pid: pid, protocol: protocol));
    }
    return sockets;
  }

  int? _extractPort(String endpoint) {
    final rightBracket = endpoint.lastIndexOf(']:');
    if (rightBracket > 0) {
      return int.tryParse(endpoint.substring(rightBracket + 2));
    }

    final colon = endpoint.lastIndexOf(':');
    if (colon < 0 || colon + 1 >= endpoint.length) {
      return null;
    }

    return int.tryParse(endpoint.substring(colon + 1));
  }

  bool _isZeroPortEndpoint(String endpoint) {
    final port = _extractPort(endpoint);
    return port == 0;
  }
}

class _ListeningSocket {
  final int port;
  final int pid;
  final String protocol;

  const _ListeningSocket({
    required this.port,
    required this.pid,
    required this.protocol,
  });
}
