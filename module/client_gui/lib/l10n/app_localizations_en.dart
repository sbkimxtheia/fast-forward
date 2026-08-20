// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'FastForward Client';

  @override
  String get clients => '클라이언트';

  @override
  String get trafficConnections => '이 터널이 중계하는 연결';

  @override
  String get trafficTunnelTotal => '이 터널이 중계한 모든 데이터';

  @override
  String get trafficDirectionHostToGuest => '서버에서 클라이언트로 중계한 데이터';

  @override
  String get trafficDirectionGuestToHost => '클라이언트에서 서버로 중계한 데이터';

  @override
  String get trafficBridgeTotal => '이 연결이 중계한 데이터';

  @override
  String get trafficTotal => '전송된 데이터 크기';

  @override
  String get trafficSpeed => '데이터 전송 속도';

  @override
  String get addressForGuest => '접속 주소';

  @override
  String get serverConfiguration => 'Server Configuration';

  @override
  String get proxyServerAddress => 'Proxy Server Address';

  @override
  String get serverAddressHint => 'e.g., 127.0.0.1';

  @override
  String get controlPort => 'Control Port';

  @override
  String get controlPortHint => 'e.g., 10000';

  @override
  String get hostPort => 'Host Port';

  @override
  String get hostPortHint => 'e.g., 20000';

  @override
  String get localPort => 'Local Port';

  @override
  String get localPortHint => 'e.g., 25565';

  @override
  String get enterServerAddress => 'Please enter server address.';

  @override
  String invalidPortNumber(String label) {
    return '$label must be a number between 1 and 65535.';
  }

  @override
  String get detectedLocalServers => 'Detected Local Servers';

  @override
  String get refresh => 'Refresh';

  @override
  String get noGameServersDetected => 'No game server ports detected.';

  @override
  String get detectionFailed => 'Detection failed';

  @override
  String get processLabel => 'Process';

  @override
  String get pidLabel => 'PID';

  @override
  String get commandLabel => 'Command';

  @override
  String get idLabel => 'ID';

  @override
  String get controlLabel => 'Control';

  @override
  String get hostLabel => 'Host';

  @override
  String get guestLabel => 'Guest';

  @override
  String get candidateLabel => 'Candidate';

  @override
  String get reasonRuleMismatch => 'Rule mismatch';

  @override
  String get reasonJavaMinecraftCommand => 'java.exe + Minecraft-related command line';

  @override
  String get reasonJavaProcess => 'java.exe process';

  @override
  String get reasonMinecraftDefaultPort => 'Default Minecraft Java port (25565)';

  @override
  String get reasonJavaDefaultMinecraftPort => 'java.exe + default Minecraft port (25565)';

  @override
  String reasonProcessNameMatch(String processName) {
    return 'Matched process name: $processName';
  }

  @override
  String reasonKnownPort(String displayName, int port) {
    return 'Known $displayName port ($port)';
  }

  @override
  String get detailVerified => 'Detailed verification completed';

  @override
  String get detailFailed => 'Detailed verification failed';

  @override
  String get detailNotSupported => 'Candidate stage (details unsupported)';

  @override
  String get detailFailedSummary => 'Detail verification failed';

  @override
  String get candidateStageSummary => 'Candidate stage';

  @override
  String get minecraftPingVerified => 'Minecraft Server Ping verified';

  @override
  String get versionLabel => 'Version';

  @override
  String get playersLabel => 'Players';

  @override
  String get motdLabel => 'MOTD';

  @override
  String get detailUnsupportedMessage => 'This game type does not support detail verification.';

  @override
  String get unknownError => 'Unknown error';

  @override
  String get process => 'Process';

  @override
  String get usePort => 'Use Port';

  @override
  String get connect => 'Connect';

  @override
  String get connecting => 'Connecting...';

  @override
  String get addNewTunnel => 'Add New Tunnel';

  @override
  String get connectionStarted => 'Started connecting to server.';

  @override
  String get connectionFailed => 'Connection failed';

  @override
  String get tunnelActive => 'Tunnel Active';

  @override
  String get initializing => 'Initializing...';

  @override
  String get noActiveTunnels => 'No active tunnels.';

  @override
  String get activeTunnels => 'Active Tunnels';

  @override
  String get tunnelNumber => 'Tunnel #';

  @override
  String get clientEndpoint => 'Client';

  @override
  String get bridges => 'Bridges';

  @override
  String get totalTraffic => 'Total Traffic';

  @override
  String get download => 'Download';

  @override
  String get upload => 'Upload';

  @override
  String portDetectionResult(int count) {
    return '$count server port(s) detected.';
  }

  @override
  String portSetTo(int port) {
    return 'Set local port to $port.';
  }
}
