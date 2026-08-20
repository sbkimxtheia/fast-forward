import 'package:fixnum/fixnum.dart';

final class FastForwardTime {
  const FastForwardTime._();

  // now
  static DateTime now() => DateTime.now();

  static int nowMs() => now().millisecondsSinceEpoch;

  static Int64 nowMs64() => Int64(nowMs());



}
