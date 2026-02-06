import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:geoflutterfire_plus/geoflutterfire_plus.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class NannyTrackProvider extends ChangeNotifier {
  bool isLoad = true;
  late GoogleMapController googleMapController;
  bool noNextLocation = false;
  late LatLng initialLocation;
  
  // Remove the old Geoflutterfire instance
  // Geoflutterfire geo = Geoflutterfire();

  Set<Marker> markerData = {};
  Uint8List? markerIcon;
  Uint8List? nextStopIcon;
  FlutterSecureStorage storage = const FlutterSecureStorage();

  getNextStopLocation() async {
    var id = await storage.read(key: "institution_id");
    var busId = await storage.read(key: "bus_id");

    FirebaseFirestore.instance
        .collection(id!)
        .doc('bus_${busId!}')
        .snapshots()
        .listen((event) {
      try {
        var lat = event["next_stop_lat_long"][0].toString();
        var longitude = event["next_stop_lat_long"][1].toString();

        markerData.add(Marker(
          markerId: const MarkerId("Next Location"),
          position: LatLng(
              double.parse(lat), double.parse(longitude)),
          infoWindow: const InfoWindow(
            title: "Next Location",
          ),
          icon: BitmapDescriptor.fromBytes(nextStopIcon!),
          onTap: () {},
        ));
        notifyListeners();
      } catch (e) {
        if (e.toString() ==
            "Bad state: field does not exist within the DocumentSnapshotPlatform") {
          try {
            var lat = event["start_location"][0].toString();
            var longitude = event["start_location"][1].toString();

            markerData.add(Marker(
              markerId: const MarkerId("Next Location"),
              position: LatLng(double.parse(lat), double.parse(longitude)),
              infoWindow: const InfoWindow(
                title: "Next Location",
              ),
              icon: BitmapDescriptor.fromBytes(nextStopIcon!),
              onTap: () {},
            ));
            notifyListeners();
          } catch (e) {
            print(e.toString());
          }
        }
      }
    });
  }

  // Example: Query nearby buses using geoflutterfire_plus
  Stream<List<DocumentSnapshot>> getNearbyBuses({
    required LatLng center,
    required double radiusInKm,
  }) async* {
    var id = await storage.read(key: "institution_id");
    
    final collectionReference = FirebaseFirestore.instance.collection(id!);
    
    // Create a GeoFirePoint for the center location
    final centerPoint = GeoFirePoint(GeoPoint(center.latitude, center.longitude));
    
    // Query buses within radius
    yield* GeoCollectionReference(collectionReference)
        .subscribeWithin(
          center: centerPoint,
          radiusInKm: radiusInKm,
          field: 'position', // The field name where GeoFirePoint is stored
          geopointFrom: (data) => (data['position'] as Map<String, dynamic>)['geopoint'] as GeoPoint,
          strictMode: true,
        );
  }

  // Example: Store bus location with GeoFirePoint
  Future<void> updateBusLocation(LatLng location) async {
    var id = await storage.read(key: "institution_id");
    var busId = await storage.read(key: "bus_id");
    
    // Create a GeoFirePoint
    final geoFirePoint = GeoFirePoint(GeoPoint(location.latitude, location.longitude));
    
    // Store in Firestore
    await FirebaseFirestore.instance
        .collection(id!)
        .doc('bus_${busId!}')
        .set({
          'position': geoFirePoint.data,
          'latitude': location.latitude,
          'longitude': location.longitude,
          'updated_at': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));
  }

  // Example: Track bus movement and update markers
  void trackBusLocation({
    required LatLng center,
    required double radiusInKm,
  }) {
    getNearbyBuses(center: center, radiusInKm: radiusInKm).listen((docs) {
      markerData.clear();
      
      for (var doc in docs) {
        var data = doc.data() as Map<String, dynamic>;
        var lat = data['latitude'];
        var lng = data['longitude'];
        
        if (lat != null && lng != null && markerIcon != null) {
          markerData.add(Marker(
            markerId: MarkerId(doc.id),
            position: LatLng(lat, lng),
            infoWindow: InfoWindow(
              title: "Bus ${doc.id}",
            ),
            icon: BitmapDescriptor.fromBytes(markerIcon!),
          ));
        }
      }
      
      notifyListeners();
    });
  }
}