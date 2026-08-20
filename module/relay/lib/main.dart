import 'package:ff_relay/cli/cli.dart';

// Hello, World!

Future<int> main(List<String> args) async {
  final cli = FastForwardRelayCliApp();
  final success = await cli.init(args);
  if (!success) {
    print('Failed to initialize Fast Forward Relay CLI. Exiting with code -1');
    return -1;
  }

  final exitCode = await cli.start();
  print('Fast Forward Relay CLI exited with code $exitCode');
  return exitCode ?? 0;
}
