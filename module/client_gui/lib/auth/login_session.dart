import 'package:json_annotation/json_annotation.dart';

part 'login_session.g.dart';

@JsonSerializable(createToJson: false)
class LoginSession {
  final String id;
  final String password;
  final int duration;
  @JsonKey(includeFromJson: false)
  final int l_timestamp;

  LoginSession({
    required this.id,
    required this.password,
    required this.duration,
  }) : l_timestamp = DateTime.now().millisecondsSinceEpoch;

  // json

  factory LoginSession.fromJson(Map<String, dynamic> json) => _$LoginSessionFromJson(json);
}
