import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:iconsax/iconsax.dart';
import 'package:provider/provider.dart';

import '../../../../provider/common/bottom_provider.dart';
import '../../main_screen/nanny_main_screen.dart';
import 'no_track_scroll_sheet.dart';

class SliderNotStartTrackScreen extends StatefulWidget {
  const SliderNotStartTrackScreen({super.key});

  @override
  State<SliderNotStartTrackScreen> createState() =>
      _SliderNotStartTrackScreenState();
}

class _SliderNotStartTrackScreenState extends State<SliderNotStartTrackScreen> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Stack(
        children: [
          const GoogleMap(
            zoomControlsEnabled: false,
            compassEnabled: false,
            mapType: MapType.terrain,
            initialCameraPosition: CameraPosition(
              bearing: 192.8334901395799,
              target: LatLng(37.42796133580664, -122.085749655962),
              zoom: 14.4746,
            ),
          ),
          const Positioned(
              top: 0,
              right: 0,
              left: 0,
              bottom: 0,
              child: ColoredBox(color: Colors.transparent)),
          ShadowContainerIcon(
            onTap: () {
              context.read<BottomProvider>().changeDetailsNavigation(
                  context.read<BottomProvider>().previousPageIndex, context);
            },
            iconData: Iconsax.arrow_left,
          ),
          const NoTrackScrollSheet()
        ],
      ),
    );
  }
}
