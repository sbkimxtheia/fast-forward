import 'package:ff_common/logging/logger.dart';
import 'package:http/http.dart';

class RelayRegion {
  final String relayId;
  final String country, city;
  final String name, address;
  final String imageUrl, pingUrl;

  RelayRegion({
    required this.relayId,
    required this.country,
    required this.imageUrl,
    required this.city,
    required this.name,
    required this.address,
    required this.pingUrl,
  });

  Future<int?> ping() async {
    try {
      final stopwatch = Stopwatch()..start();
      logger.info('pinging region $relayId at $pingUrl ...');
      final response = await get(Uri.parse(pingUrl)).timeout(Duration(milliseconds: 5000));
      stopwatch.stop();
      return response.statusCode == 200 ? stopwatch.elapsedMilliseconds : null;
    } catch (e, stt) {
      logger.warning('failed to ping region $relayId at $pingUrl (${e.runtimeType})');
      // print('ping error: $e\n$stt');
      return null;
    }
  }

  factory RelayRegion.fromJson(Map<String, dynamic> json) {
    return RelayRegion(
      relayId: json['relayId'],
      name: json['name'],
      city: json['city'],
      address: json['address'],
      country: json['country'],
      imageUrl: json['imageUrl'],
      pingUrl: json['pingUrl'],
    );
  }

  //
  static final logger = Logger('relay-region', 216);
}
