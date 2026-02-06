import 'package:flutter/material.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:locus_school/src/screens/common_screen/no_internet_screen.dart';
import 'package:provider/provider.dart';

import '../../../provider/nanny/track_provider.dart';
import '../../../widgets/custom_widgets/app_bar.dart';
import '../../../widgets/custom_widgets/loaders/loader.dart';
import '../../common_screen/no_records.dart';
import 'stop_info_tile.dart';

class TripInfoScreen extends StatefulWidget {
  const TripInfoScreen({super.key});

  @override
  State<TripInfoScreen> createState() => _TripInfoScreenState();
}

class _TripInfoScreenState extends State<TripInfoScreen> {
  @override
  void initState() {
    TrackProvider trackProvider =
        Provider.of<TrackProvider>(context, listen: false);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      trackProvider.getRouteDetails(context);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Provider.of<InternetConnectionStatus>(context) ==
            InternetConnectionStatus.disconnected
        ? const NoInternetScreen()
        : Scaffold(
            appBar: appBarWithLeading("Trip route", context, 1.0),
            body: Consumer<TrackProvider>(
              builder: (context, value, child) {
                return value.isRouteLoad
                    ? const Center(
                        child: Loader(),
                      )
                    : value.stopDetailModel.isEmpty
                        ? const NoRecordScreen()
                        : Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 16.0),
                            child: ListView.builder(
                                shrinkWrap: true,
                                itemCount: value.stopDetailModel.length,
                                itemBuilder: (context, index) {
                                  var list = value.isRouteReversed
                                      ? value.stopDetailModel.reversed.toList()
                                      : value.stopDetailModel;

                                  return StopTripInfoTile(
                                    address: list[index].address,
                                    isEnable: value.stopCounts.contains(
                                            int.parse(value
                                                .stopDetailModel[index].stopId))
                                        ? true
                                        : false,
                                    iconData: index == 0
                                        ? Icons.home
                                        : Icons.location_on,
                                    isLast: index ==
                                        value.stopDetailModel.length - 1,
                                    title: index ==
                                            value.stopDetailModel.length - 1
                                        ? "Last stop"
                                        : value.isRouteReversed
                                            ? "Drop"
                                            : "Pick up",
                                    studentCount: list[index].studentCount,
                                  );
                                }),
                          );
              },
            ));
    //  FutureBuilder(
    //     future: Provider.of<TrackProvider>(context, listen: false)
    //         .getRouteDetails(context),
    //     builder: (context, snapshot) {
    //       if (snapshot.connectionState == ConnectionState.waiting) {
    //         return Center(
    //           child: Loader(),
    //         );
    //       } else {
    //         if (snapshot.error != null) {
    //           return Center(
    //             child: TitleTextWidget(title: "No Internet"),
    //           );
    //         } else {
    //           return Consumer<TrackProvider>(
    //               builder: (context, value, child) {
    //             return value.stopDetailModel.length == 0
    //                 ? NoRecordScreen()
    //                 : Padding(
    //                     padding:
    //                         const EdgeInsets.symmetric(horizontal: 16.0),
    //                     child: ListView.builder(
    //                         shrinkWrap: true,
    //                         itemCount: value.stopDetailModel.length,
    //                         itemBuilder: (context, index) {
    //                           var list = value.isRouteReversed
    //                               ? value.stopDetailModel.reversed.toList()
    //                               : value.stopDetailModel;

    //                           return StopTripInfoTile(
    //                             address: list[index].address,
    //                             isEnable: value.stopCounts.contains(
    //                                     int.parse(value
    //                                         .stopDetailModel[index].stopId))
    //                                 ? true
    //                                 : false,
    //                             iconData: index == 0
    //                                 ? Icons.home
    //                                 : Icons.location_on,
    //                             isLast: index ==
    //                                 value.stopDetailModel.length - 1,
    //                             title: index ==
    //                                     value.stopDetailModel.length - 1
    //                                 ? "Last stop"
    //                                 : value.isRouteReversed
    //                                     ? "Drop"
    //                                     : "Pick up",
    //                             studentCount: list[index].studentCount,
    //                           );
    //                         }),
    //                   );
    //           });
    //         }
    //       }
    //     }));
  }
}
