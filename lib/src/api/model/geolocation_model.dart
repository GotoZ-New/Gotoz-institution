class GeolocationModel {
  final int id;
  final double latitude;
  final double longitude;
  final bool isTracked;
  final bool isEntered;
  final bool isExisted;

  GeolocationModel(
      {required this.id,
      required this.latitude,
      required this.longitude,
      required this.isTracked,
      required this.isEntered,
      required this.isExisted});
}
