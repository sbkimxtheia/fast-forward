import 'package:ff_client_gui/discovery/server_kind.dart';
import 'package:ff_client_gui/discovery/server_process/process.dart';

class ServerCandidate {
  final KnownServerKind kind;
  final ServerProcessInfo process;

  ServerCandidate({
    required this.kind,
    required this.process,
  });
}
