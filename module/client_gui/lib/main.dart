import 'dart:io';

import 'package:ff_client_gui/core.dart';
import 'package:ff_common/core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';

import 'app/app.dart';

// May all your dreams
// come true :)

void main() async {

  WidgetsFlutterBinding.ensureInitialized();
  final package = await PackageInfo.fromPlatform();
  await FastForwardClientCore.init(
    debugMode: kDebugMode,
    version: package.version,
    buildNumber: package.buildNumber,
    osName: Platform.operatingSystem,
    osVersion: Platform.operatingSystemVersion,
  );

  runApp(const FastForwardClientGuiApp());
}
