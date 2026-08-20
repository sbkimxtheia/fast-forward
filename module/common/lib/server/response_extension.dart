import 'dart:convert';

import 'package:http/http.dart';

extension ResponseExtension on Response {
  Map<String, dynamic> json() => jsonDecode(utf8.decode(bodyBytes));

  T jsonAs<T>(T Function(Map<String, dynamic>) fromJson) => fromJson(json());

  bool get ok => 200 <= statusCode && statusCode <= 206;
}
