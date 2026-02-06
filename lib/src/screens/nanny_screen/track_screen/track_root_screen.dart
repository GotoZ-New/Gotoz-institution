import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';

import '../../../helper/utils/location_data.dart';
import '../../../provider/nanny/nanny_provider.dart';
import '../../../widgets/custom_widgets/loaders/loader.dart';
import '../../common_screen/permission_screen/location_permission.dart';
import 'no_track/slide_not_start_track_screen.dart';
import 'track_screen.dart';

class TrackRootScreen extends StatefulWidget {
  const TrackRootScreen({super.key});

  @override
  State<TrackRootScreen> createState() => _TrackRootScreenState();
}

class _TrackRootScreenState extends State<TrackRootScreen> {
  bool isLoad = true;
  bool isGranted = false;
  @override
  void initState() {
    super.initState();
    checkPermission();
  }

  checkPermission() async {
    isLoad = true;
    if (mounted) {
      setState(() {});
    }
    PermissionStatus status = await LocationData().getLocationStatus();
    if (status == PermissionStatus.permanentlyDenied) {
      const LocationPermissionScreen(
        nextScreen: TrackRootScreen(),
      ).permissionDeniedDialog(context);
    } else if (status == PermissionStatus.denied) {
      isGranted = false;
    } else if (status == PermissionStatus.granted) {
      isGranted = true;
    }
    isLoad = false;
    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return isLoad
        ? const Loader()
        : !isGranted
            ? const LocationPermissionScreen(
                nextScreen: TrackRootScreen(),
              )
            : (!context.read<NannyProvider>().isSlideToStart ||
                    context
                            .read<NannyProvider>()
                            .nannyModel!
                            .records[0]
                            .isAllocated ==
                        false)
                ? const SliderNotStartTrackScreen()
                : const TrackScreen();
  }
}
