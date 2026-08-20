// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'FastForward クライアント';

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
  String get serverConfiguration => 'サーバー設定';

  @override
  String get proxyServerAddress => 'プロキシサーバーアドレス';

  @override
  String get serverAddressHint => '例: 127.0.0.1';

  @override
  String get controlPort => '制御ポート';

  @override
  String get controlPortHint => '例: 10000';

  @override
  String get hostPort => 'ホストポート';

  @override
  String get hostPortHint => '例: 20000';

  @override
  String get localPort => 'ローカルポート';

  @override
  String get localPortHint => '例: 25565';

  @override
  String get enterServerAddress => 'サーバーアドレスを入力してください。';

  @override
  String invalidPortNumber(String label) {
    return '$labelは1～65535の範囲の数値である必要があります。';
  }

  @override
  String get detectedLocalServers => '検出されたローカルサーバー';

  @override
  String get refresh => '更新';

  @override
  String get noGameServersDetected => 'ゲームサーバーのポートが検出されませんでした。';

  @override
  String get detectionFailed => '検出に失敗しました';

  @override
  String get processLabel => 'プロセス';

  @override
  String get pidLabel => 'PID';

  @override
  String get commandLabel => 'コマンド';

  @override
  String get idLabel => 'ID';

  @override
  String get controlLabel => '制御';

  @override
  String get hostLabel => 'ホスト';

  @override
  String get guestLabel => 'ゲスト';

  @override
  String get candidateLabel => '候補';

  @override
  String get reasonRuleMismatch => 'ルール不一致';

  @override
  String get reasonJavaMinecraftCommand => 'java.exe + Minecraft 関連コマンドライン';

  @override
  String get reasonJavaProcess => 'java.exe プロセス';

  @override
  String get reasonMinecraftDefaultPort => 'デフォルト Minecraft Java ポート (25565)';

  @override
  String get reasonJavaDefaultMinecraftPort => 'java.exe + デフォルト Minecraft ポート (25565)';

  @override
  String reasonProcessNameMatch(String processName) {
    return 'プロセス名一致: $processName';
  }

  @override
  String reasonKnownPort(String displayName, int port) {
    return '既知の $displayName ポート ($port)';
  }

  @override
  String get detailVerified => '詳細情報の確認完了';

  @override
  String get detailFailed => '詳細情報の確認失敗';

  @override
  String get detailNotSupported => '候補段階 (詳細確認未対応)';

  @override
  String get detailFailedSummary => '詳細確認失敗';

  @override
  String get candidateStageSummary => '候補段階';

  @override
  String get minecraftPingVerified => 'Minecraft Server Ping 確認完了';

  @override
  String get versionLabel => 'バージョン';

  @override
  String get playersLabel => 'プレイヤー';

  @override
  String get motdLabel => 'MOTD';

  @override
  String get detailUnsupportedMessage => 'このゲーム種類は詳細確認をサポートしていません。';

  @override
  String get unknownError => '不明なエラー';

  @override
  String get process => 'プロセス';

  @override
  String get usePort => 'このポートを使用';

  @override
  String get connect => '接続';

  @override
  String get connecting => '接続中...';

  @override
  String get addNewTunnel => '新しいトンネルを追加';

  @override
  String get connectionStarted => 'サーバーへの接続を開始しました。';

  @override
  String get connectionFailed => '接続失敗';

  @override
  String get tunnelActive => 'トンネルアクティブ';

  @override
  String get initializing => '初期化中...';

  @override
  String get noActiveTunnels => 'アクティブなトンネルがありません。';

  @override
  String get activeTunnels => 'アクティブなトンネル';

  @override
  String get tunnelNumber => 'トンネル #';

  @override
  String get clientEndpoint => 'クライアント';

  @override
  String get bridges => 'ブリッジ';

  @override
  String get totalTraffic => 'トータルトラフィック';

  @override
  String get download => 'ダウンロード';

  @override
  String get upload => 'アップロード';

  @override
  String portDetectionResult(int count) {
    return '$count個のサーバーポートが検出されました。';
  }

  @override
  String portSetTo(int port) {
    return 'ローカルポートを$portに設定しました。';
  }
}
