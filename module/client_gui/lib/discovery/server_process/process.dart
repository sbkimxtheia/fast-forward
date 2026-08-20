class ServerProcessInfo {
  final int pid;
  final int port;
  final String name;
  final String protocol;
  final String commandLine;

  ServerProcessInfo({
    required this.pid,
    required this.port,
    required this.name,
    required this.protocol,
    required this.commandLine,
  });
}
