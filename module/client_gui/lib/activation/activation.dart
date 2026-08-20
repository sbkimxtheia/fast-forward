import 'package:ff_client_gui/auth/credential.dart';
import 'package:json_annotation/json_annotation.dart';

class Activation {
  final UserCredential credential;
  final int duration;

  Activation({
    required this.credential,
    required this.duration,
  });
}
