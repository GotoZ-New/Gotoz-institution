import 'package:google_maps_flutter/google_maps_flutter.dart';

class LocationCheckCrossModel {
  final LatLng? latLng;
  final int? locationId;
  final bool isNextStop;

  LocationCheckCrossModel(this.latLng, this.locationId, this.isNextStop);
}
