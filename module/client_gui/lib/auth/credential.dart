import 'package:json_annotation/json_annotation.dart';

part 'credential.g.dart';

@JsonSerializable()
class UserCredential {
  final String id;
  final String name;
  final String? avatarUrl;

  final String authToken;

  UserCredential({
    required this.id,
    required this.name,
    required this.avatarUrl,
    required this.authToken,
  });

  // json

  factory UserCredential.fromJson(Map<String, dynamic> json) => _$UserCredentialFromJson(json);

  Map<String, dynamic> toJson() => _$UserCredentialToJson(this);
}
