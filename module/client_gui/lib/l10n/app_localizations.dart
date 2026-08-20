import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('en'), Locale('ja'), Locale('ko')];

  /// No description provided for @appTitle.
  ///
  /// In ko, this message translates to:
  /// **'FastForward 클라이언트'**
  String get appTitle;

  /// No description provided for @clients.
  ///
  /// In ko, this message translates to:
  /// **'클라이언트'**
  String get clients;

  /// No description provided for @trafficConnections.
  ///
  /// In ko, this message translates to:
  /// **'이 터널이 중계하는 연결'**
  String get trafficConnections;

  /// No description provided for @trafficTunnelTotal.
  ///
  /// In ko, this message translates to:
  /// **'이 터널이 중계한 모든 데이터'**
  String get trafficTunnelTotal;

  /// No description provided for @trafficDirectionHostToGuest.
  ///
  /// In ko, this message translates to:
  /// **'서버에서 클라이언트로 중계한 데이터'**
  String get trafficDirectionHostToGuest;

  /// No description provided for @trafficDirectionGuestToHost.
  ///
  /// In ko, this message translates to:
  /// **'클라이언트에서 서버로 중계한 데이터'**
  String get trafficDirectionGuestToHost;

  /// No description provided for @trafficBridgeTotal.
  ///
  /// In ko, this message translates to:
  /// **'이 연결이 중계한 데이터'**
  String get trafficBridgeTotal;

  /// No description provided for @trafficTotal.
  ///
  /// In ko, this message translates to:
  /// **'전송된 데이터 크기'**
  String get trafficTotal;

  /// No description provided for @trafficSpeed.
  ///
  /// In ko, this message translates to:
  /// **'데이터 전송 속도'**
  String get trafficSpeed;

  /// No description provided for @addressForGuest.
  ///
  /// In ko, this message translates to:
  /// **'접속 주소'**
  String get addressForGuest;

  /// No description provided for @serverConfiguration.
  ///
  /// In ko, this message translates to:
  /// **'서버 설정'**
  String get serverConfiguration;

  /// No description provided for @proxyServerAddress.
  ///
  /// In ko, this message translates to:
  /// **'프록시 서버 주소'**
  String get proxyServerAddress;

  /// No description provided for @serverAddressHint.
  ///
  /// In ko, this message translates to:
  /// **'예: 127.0.0.1'**
  String get serverAddressHint;

  /// No description provided for @controlPort.
  ///
  /// In ko, this message translates to:
  /// **'제어 포트'**
  String get controlPort;

  /// No description provided for @controlPortHint.
  ///
  /// In ko, this message translates to:
  /// **'예: 10000'**
  String get controlPortHint;

  /// No description provided for @hostPort.
  ///
  /// In ko, this message translates to:
  /// **'호스트 포트'**
  String get hostPort;

  /// No description provided for @hostPortHint.
  ///
  /// In ko, this message translates to:
  /// **'예: 20000'**
  String get hostPortHint;

  /// No description provided for @localPort.
  ///
  /// In ko, this message translates to:
  /// **'로컬 포트'**
  String get localPort;

  /// No description provided for @localPortHint.
  ///
  /// In ko, this message translates to:
  /// **'예: 25565'**
  String get localPortHint;

  /// No description provided for @enterServerAddress.
  ///
  /// In ko, this message translates to:
  /// **'서버 주소를 입력하세요.'**
  String get enterServerAddress;

  /// 포트 번호 오류 메시지
  ///
  /// In ko, this message translates to:
  /// **'{label}는 1~65535 범위의 숫자여야 합니다.'**
  String invalidPortNumber(String label);

  /// No description provided for @detectedLocalServers.
  ///
  /// In ko, this message translates to:
  /// **'감지된 로컬 서버'**
  String get detectedLocalServers;

  /// No description provided for @refresh.
  ///
  /// In ko, this message translates to:
  /// **'새로고침'**
  String get refresh;

  /// No description provided for @noGameServersDetected.
  ///
  /// In ko, this message translates to:
  /// **'감지된 게임 서버 포트가 없습니다.'**
  String get noGameServersDetected;

  /// No description provided for @detectionFailed.
  ///
  /// In ko, this message translates to:
  /// **'포트 검색 실패'**
  String get detectionFailed;

  /// No description provided for @processLabel.
  ///
  /// In ko, this message translates to:
  /// **'프로세스'**
  String get processLabel;

  /// No description provided for @pidLabel.
  ///
  /// In ko, this message translates to:
  /// **'PID'**
  String get pidLabel;

  /// No description provided for @commandLabel.
  ///
  /// In ko, this message translates to:
  /// **'명령어'**
  String get commandLabel;

  /// No description provided for @idLabel.
  ///
  /// In ko, this message translates to:
  /// **'ID'**
  String get idLabel;

  /// No description provided for @controlLabel.
  ///
  /// In ko, this message translates to:
  /// **'제어'**
  String get controlLabel;

  /// No description provided for @hostLabel.
  ///
  /// In ko, this message translates to:
  /// **'호스트'**
  String get hostLabel;

  /// No description provided for @guestLabel.
  ///
  /// In ko, this message translates to:
  /// **'게스트'**
  String get guestLabel;

  /// No description provided for @candidateLabel.
  ///
  /// In ko, this message translates to:
  /// **'후보'**
  String get candidateLabel;

  /// No description provided for @reasonRuleMismatch.
  ///
  /// In ko, this message translates to:
  /// **'규칙 불일치'**
  String get reasonRuleMismatch;

  /// No description provided for @reasonJavaMinecraftCommand.
  ///
  /// In ko, this message translates to:
  /// **'java.exe + Minecraft 관련 커맨드라인'**
  String get reasonJavaMinecraftCommand;

  /// No description provided for @reasonJavaProcess.
  ///
  /// In ko, this message translates to:
  /// **'java.exe 프로세스'**
  String get reasonJavaProcess;

  /// No description provided for @reasonMinecraftDefaultPort.
  ///
  /// In ko, this message translates to:
  /// **'기본 Minecraft Java 포트(25565)'**
  String get reasonMinecraftDefaultPort;

  /// No description provided for @reasonJavaDefaultMinecraftPort.
  ///
  /// In ko, this message translates to:
  /// **'java.exe + 기본 Minecraft 포트(25565)'**
  String get reasonJavaDefaultMinecraftPort;

  /// No description provided for @reasonProcessNameMatch.
  ///
  /// In ko, this message translates to:
  /// **'프로세스명 일치: {processName}'**
  String reasonProcessNameMatch(String processName);

  /// No description provided for @reasonKnownPort.
  ///
  /// In ko, this message translates to:
  /// **'알려진 {displayName} 포트({port})'**
  String reasonKnownPort(String displayName, int port);

  /// No description provided for @detailVerified.
  ///
  /// In ko, this message translates to:
  /// **'세부 정보 확인 완료'**
  String get detailVerified;

  /// No description provided for @detailFailed.
  ///
  /// In ko, this message translates to:
  /// **'세부 정보 확인 실패'**
  String get detailFailed;

  /// No description provided for @detailNotSupported.
  ///
  /// In ko, this message translates to:
  /// **'후보 단계 (세부 확인 미지원)'**
  String get detailNotSupported;

  /// No description provided for @detailFailedSummary.
  ///
  /// In ko, this message translates to:
  /// **'세부 확인 실패'**
  String get detailFailedSummary;

  /// No description provided for @candidateStageSummary.
  ///
  /// In ko, this message translates to:
  /// **'후보 단계'**
  String get candidateStageSummary;

  /// No description provided for @minecraftPingVerified.
  ///
  /// In ko, this message translates to:
  /// **'Minecraft Server Ping 확인 완료'**
  String get minecraftPingVerified;

  /// No description provided for @versionLabel.
  ///
  /// In ko, this message translates to:
  /// **'버전'**
  String get versionLabel;

  /// No description provided for @playersLabel.
  ///
  /// In ko, this message translates to:
  /// **'플레이어'**
  String get playersLabel;

  /// No description provided for @motdLabel.
  ///
  /// In ko, this message translates to:
  /// **'MOTD'**
  String get motdLabel;

  /// No description provided for @detailUnsupportedMessage.
  ///
  /// In ko, this message translates to:
  /// **'이 게임 유형은 세부 확인을 지원하지 않습니다.'**
  String get detailUnsupportedMessage;

  /// No description provided for @unknownError.
  ///
  /// In ko, this message translates to:
  /// **'알 수 없는 오류'**
  String get unknownError;

  /// No description provided for @process.
  ///
  /// In ko, this message translates to:
  /// **'프로세스'**
  String get process;

  /// No description provided for @usePort.
  ///
  /// In ko, this message translates to:
  /// **'이 포트 사용'**
  String get usePort;

  /// No description provided for @connect.
  ///
  /// In ko, this message translates to:
  /// **'연결'**
  String get connect;

  /// No description provided for @connecting.
  ///
  /// In ko, this message translates to:
  /// **'연결 중...'**
  String get connecting;

  /// No description provided for @addNewTunnel.
  ///
  /// In ko, this message translates to:
  /// **'추가 터널 연결'**
  String get addNewTunnel;

  /// No description provided for @connectionStarted.
  ///
  /// In ko, this message translates to:
  /// **'서버 연결을 시작했습니다.'**
  String get connectionStarted;

  /// No description provided for @connectionFailed.
  ///
  /// In ko, this message translates to:
  /// **'연결 실패'**
  String get connectionFailed;

  /// No description provided for @tunnelActive.
  ///
  /// In ko, this message translates to:
  /// **'터널 활성'**
  String get tunnelActive;

  /// No description provided for @initializing.
  ///
  /// In ko, this message translates to:
  /// **'초기화 중...'**
  String get initializing;

  /// No description provided for @noActiveTunnels.
  ///
  /// In ko, this message translates to:
  /// **'활성 터널이 없습니다.'**
  String get noActiveTunnels;

  /// No description provided for @activeTunnels.
  ///
  /// In ko, this message translates to:
  /// **'활성 터널'**
  String get activeTunnels;

  /// No description provided for @tunnelNumber.
  ///
  /// In ko, this message translates to:
  /// **'터널 #'**
  String get tunnelNumber;

  /// No description provided for @clientEndpoint.
  ///
  /// In ko, this message translates to:
  /// **'클라이언트'**
  String get clientEndpoint;

  /// No description provided for @bridges.
  ///
  /// In ko, this message translates to:
  /// **'브릿지'**
  String get bridges;

  /// No description provided for @totalTraffic.
  ///
  /// In ko, this message translates to:
  /// **'전체 트래픽'**
  String get totalTraffic;

  /// No description provided for @download.
  ///
  /// In ko, this message translates to:
  /// **'다운로드'**
  String get download;

  /// No description provided for @upload.
  ///
  /// In ko, this message translates to:
  /// **'업로드'**
  String get upload;

  /// 포트 감지 결과
  ///
  /// In ko, this message translates to:
  /// **'{count}개의 서버 포트가 감지되었습니다.'**
  String portDetectionResult(int count);

  /// 포트가 설정되었을 때의 메시지
  ///
  /// In ko, this message translates to:
  /// **'로컬 포트를 {port}로 설정했습니다.'**
  String portSetTo(int port);
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en', 'ja', 'ko'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
