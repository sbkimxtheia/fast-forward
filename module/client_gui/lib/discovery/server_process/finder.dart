import 'dart:io';

import 'finder_windows.dart';
import 'process.dart';

abstract interface class ServerProcessFinder {
  Future<List<ServerProcessInfo>> findServerProcesses();

  //
  static ServerProcessFinder? ofPlatform() {
    if (Platform.isWindows) {
      return ServerProcessFinderWindows();
    }
    return null;
  }
}
