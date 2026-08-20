import 'package:ff_client_gui/relay/region.dart';

class RelayRegionList {
  final String clientIp;
  final List<RelayRegion> regions;
  final Map<String, double> distances;

  RelayRegionList({
    required this.clientIp,
    required this.regions,
    required this.distances,
  });

  factory RelayRegionList.fromJson(Map<String, dynamic> json) {
    final clientIp = json['clientIp'] as String;
    final regions = (json['regions'] as List).map((e) => RelayRegion.fromJson(e)).toList();
    final distances = (json['distances'] as Map<String, dynamic>).map((key, value) => MapEntry(key, (value as num).toDouble()));
    return RelayRegionList(
      clientIp: clientIp,
      regions: regions,
      distances: distances,
    );
  }
}
