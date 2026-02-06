import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:geoflutterfire_plus/geoflutterfire_plus.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:iconsax/iconsax.dart';
import 'package:provider/provider.dart';

import '../../../helper/utils/image_url_generate.dart';
import '../../../helper/utils/size_config.dart';
import '../../../provider/common/bottom_provider.dart';
import '../../../provider/track/nanny_track_provider.dart';
import '../../../widgets/custom_widgets/loaders/loader.dart';
import '../main_screen/nanny_main_screen.dart';
import 'track_scroll_sheet.dart';

class TrackScreen extends StatefulWidget {
  const TrackScreen({super.key});

  @override
  State<TrackScreen> createState() => _TrackScreenState();
}

class _TrackScreenState extends State<TrackScreen> {
  bool isLoad = true;
  late GoogleMapController googleMapController;
  bool noNextLocation = false;
  late LatLng initialLocation;
  // GeoFlutterFire is no longer needed - using GeoFirePoint directly

  Set<Marker> markerData = {};
  Uint8List? markerIcon;
  Uint8List? nextStopIcon;
  FlutterSecureStorage storage = const FlutterSecureStorage();
  late StreamSubscription<Position> positionStream;

  late NannyTrackProvider nannyTrackProvider;

  Future<Position> getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return Future.error(
          'Location permissions are permanently denied, we cannot request permissions.');
    }
    Position currentPosiition = await Geolocator.getCurrentPosition();
    return currentPosiition;
  }

  fetchData() async {
    Position curPos = await getCurrentLocation();
    initialLocation = LatLng(curPos.latitude, curPos.longitude);

    isLoad = false;

    changeState();
  }

  void onMapCreated(GoogleMapController mapController) async {
    googleMapController = mapController;
    markerIcon = await loadBitMapIcon(
      'assets/icons/school_bus.png',
    );
    nextStopIcon = await loadBitMapIcon('assets/icons/location_red.png');
    positionStream = Geolocator.getPositionStream(
            locationSettings: const LocationSettings(
              accuracy: LocationAccuracy.high,
              distanceFilter: 10,
            ))
        .listen((Position position) async {
      googleMapController.animateCamera(
        CameraUpdate.newCameraPosition(CameraPosition(
          zoom: 18,
          target: LatLng(position.latitude, position.longitude),
        )),
      );
      GeoFirePoint myLocation = GeoFirePoint(
          GeoPoint(position.latitude, position.longitude));
      markerData.add(Marker(
        markerId: const MarkerId("Current Location"),
        position: LatLng(position.latitude, position.longitude),
        infoWindow: const InfoWindow(
          title: "Bus Location",
        ),
        icon: BitmapDescriptor.fromBytes(markerIcon!),
        onTap: () {},
      ));
      await getNextStopLocation();
      changeState();
    });
    changeState();
  }

  getNextStopLocation() async {
    var id = await storage.read(key: "institution_id");
    var busId = await storage.read(key: "bus_id");

    FirebaseFirestore.instance
        .collection(id!)
        .doc('bus_${busId!.toString()}')
        .snapshots()
        .listen((event) {
      try {
        var lat = event["next_stop_lat_long"][0].toString();
        var longitude = event["next_stop_lat_long"][1].toString();

        markerData.add(Marker(
          markerId: const MarkerId("Next Location"),
          position: LatLng(
              double.parse(lat.toString()), double.parse(longitude.toString())),
          infoWindow: const InfoWindow(
            title: "Next Location",
          ),
          icon: BitmapDescriptor.fromBytes(nextStopIcon!),
          onTap: () {},
        ));
      } catch (e) {
        if (e.toString() ==
            "Bad state: field does not exist within the DocumentSnapshotPlatform") {
          try {
            var lat = event["start_location"][0].toString();
            var longitude = event["start_location"][1].toString();

            markerData.add(Marker(
              markerId: const MarkerId("Next Location"),
              position: LatLng(double.parse(lat.toString()),
                  double.parse(longitude.toString())),
              infoWindow: const InfoWindow(
                title: "Next Location",
              ),
              icon: BitmapDescriptor.fromBytes(nextStopIcon!),
              onTap: () {},
            ));
          } catch (e) {
            debugPrint(e.toString());
          }
        }
      }
    });
  }

  loadBitMapIcon(String url) async {
    var icon = await getBytesFromAsset(url, 100);
    return icon;
  }

  initialize() {
    fetchData();
  }

  changeState() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void initState() {
    super.initState();
    nannyTrackProvider =
        Provider.of<NannyTrackProvider>(context, listen: false);
    nannyTrackProvider.getNextStopLocation();
    initialize();
  }

  @override
  void dispose() {
    googleMapController.dispose();
    positionStream.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return SafeArea(
      child: Scaffold(
        body: isLoad
            ? const Loader()
            : Stack(
                children: [
                  GoogleMap(
                      mapType: MapType.terrain,
                      initialCameraPosition:
                          CameraPosition(target: initialLocation, zoom: 12),
                      compassEnabled: false,
                      markers: markerData,
                      onMapCreated: onMapCreated),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ShadowContainerIcon(
                        onTap: () {
                          context
                              .read<BottomProvider>()
                              .changeDetailsNavigation(0, context);
                        },
                        iconData: Iconsax.arrow_left,
                        backgroundColor: const Color.fromRGBO(5, 31, 50, 0.1),
                      ),
                    ],
                  ),
                  const TrackScrollSheet(),
                ],
              ),
      ),
    );
  }
}
