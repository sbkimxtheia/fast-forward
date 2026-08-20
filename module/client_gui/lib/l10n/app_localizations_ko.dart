// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appTitle => 'FastForward 클라이언트';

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
  String get serverConfiguration => '서버 설정';

  @override
  String get proxyServerAddress => '프록시 서버 주소';

  @override
  String get serverAddressHint => '예: 127.0.0.1';

  @override
  String get controlPort => '제어 포트';

  @override
  String get controlPortHint => '예: 10000';

  @override
  String get hostPort => '호스트 포트';

  @override
  String get hostPortHint => '예: 20000';

  @override
  String get localPort => '로컬 포트';

  @override
  String get localPortHint => '예: 25565';

  @override
  String get enterServerAddress => '서버 주소를 입력하세요.';

  @override
  String invalidPortNumber(String label) {
    return '$label는 1~65535 범위의 숫자여야 합니다.';
  }

  @override
  String get detectedLocalServers => '감지된 로컬 서버';

  @override
  String get refresh => '새로고침';

  @override
  String get noGameServersDetected => '감지된 게임 서버 포트가 없습니다.';

  @override
  String get detectionFailed => '포트 검색 실패';

  @override
  String get processLabel => '프로세스';

  @override
  String get pidLabel => 'PID';

  @override
  String get commandLabel => '명령어';

  @override
  String get idLabel => 'ID';

  @override
  String get controlLabel => '제어';

  @override
  String get hostLabel => '호스트';

  @override
  String get guestLabel => '게스트';

  @override
  String get candidateLabel => '후보';

  @override
  String get reasonRuleMismatch => '규칙 불일치';

  @override
  String get reasonJavaMinecraftCommand => 'java.exe + Minecraft 관련 커맨드라인';

  @override
  String get reasonJavaProcess => 'java.exe 프로세스';

  @override
  String get reasonMinecraftDefaultPort => '기본 Minecraft Java 포트(25565)';

  @override
  String get reasonJavaDefaultMinecraftPort => 'java.exe + 기본 Minecraft 포트(25565)';

  @override
  String reasonProcessNameMatch(String processName) {
    return '프로세스명 일치: $processName';
  }

  @override
  String reasonKnownPort(String displayName, int port) {
    return '알려진 $displayName 포트($port)';
  }

  @override
  String get detailVerified => '세부 정보 확인 완료';

  @override
  String get detailFailed => '세부 정보 확인 실패';

  @override
  String get detailNotSupported => '후보 단계 (세부 확인 미지원)';

  @override
  String get detailFailedSummary => '세부 확인 실패';

  @override
  String get candidateStageSummary => '후보 단계';

  @override
  String get minecraftPingVerified => 'Minecraft Server Ping 확인 완료';

  @override
  String get versionLabel => '버전';

  @override
  String get playersLabel => '플레이어';

  @override
  String get motdLabel => 'MOTD';

  @override
  String get detailUnsupportedMessage => '이 게임 유형은 세부 확인을 지원하지 않습니다.';

  @override
  String get unknownError => '알 수 없는 오류';

  @override
  String get process => '프로세스';

  @override
  String get usePort => '이 포트 사용';

  @override
  String get connect => '연결';

  @override
  String get connecting => '연결 중...';

  @override
  String get addNewTunnel => '추가 터널 연결';

  @override
  String get connectionStarted => '서버 연결을 시작했습니다.';

  @override
  String get connectionFailed => '연결 실패';

  @override
  String get tunnelActive => '터널 활성';

  @override
  String get initializing => '초기화 중...';

  @override
  String get noActiveTunnels => '활성 터널이 없습니다.';

  @override
  String get activeTunnels => '활성 터널';

  @override
  String get tunnelNumber => '터널 #';

  @override
  String get clientEndpoint => '클라이언트';

  @override
  String get bridges => '브릿지';

  @override
  String get totalTraffic => '전체 트래픽';

  @override
  String get download => '다운로드';

  @override
  String get upload => '업로드';

  @override
  String portDetectionResult(int count) {
    return '$count개의 서버 포트가 감지되었습니다.';
  }

  @override
  String portSetTo(int port) {
    return '로컬 포트를 $port로 설정했습니다.';
  }
}
