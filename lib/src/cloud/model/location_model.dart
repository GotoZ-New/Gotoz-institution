import 'package:cloud_firestore/cloud_firestore.dart';

class Location {
  final String latString;
  final String longString;
  final GeoPoint geoPoint;
  final Timestamp timestamp;

  Location(
      {required this.latString,
      required this.longString,
      required this.geoPoint,
      required this.timestamp});

  final CollectionReference locationCollection =
      FirebaseFirestore.instance.collection('location-collection');
}
