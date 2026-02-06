import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:locus_school/src/screens/common_screen/no_internet_screen.dart';
import 'package:provider/provider.dart';

import '../../../constants/text_style.dart';
import '../../../helper/utils/navigation.dart';
import '../../../helper/utils/size_config.dart';
import '../../../provider/auth/profile_provider.dart';
import '../../../provider/nanny/nanny_provider.dart';
import '../../../widgets/custom_widgets/app_bar.dart';
import '../../../widgets/custom_widgets/box/horizontal_box.dart';
import '../../../widgets/custom_widgets/box/vertical_box.dart';
import '../../../widgets/custom_widgets/button/custom_button.dart';
import '../../../widgets/custom_widgets/container/image_curve_container.dart';
import '../../../widgets/custom_widgets/dialog/custom_dialog.dart';
import '../../../widgets/custom_widgets/loaders/loader.dart';
import '../../../widgets/custom_widgets/text/sub_title_text.dart';
import '../../../widgets/custom_widgets/text/title_text.dart';
import '../../../widgets/custom_widgets/tile/address_nav_tile.dart';
import '../../../widgets/custom_widgets/tile/address_tile.dart';
import '../student_list_screen/student_list_screen.dart';
import '../trip_route_screen/trip_route_screen.dart';
import 'no_allocation_screen.dart';
import 'scan_id_button.dart';

class NannyHomeScreen extends StatefulWidget {
  const NannyHomeScreen({Key? key}) : super(key: key);

  @override
  State<NannyHomeScreen> createState() => _NannyHomeScreenState();
}

class _NannyHomeScreenState extends State<NannyHomeScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
        future: Provider.of<NannyProvider>(context, listen: false)
            .getNannyDetails(context: context),
        builder: (context, dataSnapshot) {
          if (dataSnapshot.connectionState == ConnectionState.waiting) {
            return Provider.of<InternetConnectionStatus>(context) ==
                    InternetConnectionStatus.disconnected
                ? const NoInternetScreen()
                : const Scaffold(
                    body: Center(
                      child: Loader(),
                    ),
                  );
          } else {
            if (dataSnapshot.error != null) {
              return const Center(
                child: Text('An error occured'),
              );
            } else {
              return Consumer<NannyProvider>(
                builder: (context, pro, child) => pro.nannyModel == null
                    ? const SizedBox.shrink()
                    : (pro.nannyModel == null ||
                            pro.nannyModel!.records.isEmpty)
                        ? const LogoutScreen()
                        : Scaffold(
                            backgroundColor:
                                const Color.fromRGBO(246, 246, 252, 1),
                            appBar: appbarWithAction(
                                context,
                                pro.nannyModel!.records[0].imageFilename,
                                const SizedBox.shrink(),
                                // ShadowContainerIcon(
                                //   onTap: () {
                                //     navigationToScreen(
                                //         context, NotificationScreen());
                                //   },
                                //   iconData: Iconsax.notification,
                                // ),
                                isImage: pro.nannyModel!.records[0].isImage,
                                name: pro.nannyModel!.records[0].nannyName),
                            body: Consumer<NannyProvider>(
                                builder: (context, provider, _) {
                              return provider
                                          .nannyModel!.records[0].isAllocated ==
                                      false
                                  ? const NoAllocationScreen()
                                  : ListView(
                                      shrinkWrap: true,
                                      children: [
                                        Consumer<NannyProvider>(
                                          builder: (context, provider, _) {
                                            return DecoratedBox(
                                              decoration: const BoxDecoration(
                                                color: Colors.white,
                                                borderRadius: BorderRadius.only(
                                                  bottomLeft:
                                                      Radius.circular(30),
                                                  bottomRight:
                                                      Radius.circular(30),
                                                ),
                                              ),
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.all(16.0),
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    const VerticalBox(
                                                        height: 12),
                                                    const TitleTextWidget(
                                                      title: "Bus Details",
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    ),
                                                    AddressTile(
                                                      title: "Vehicle No:",
                                                      subWidget: Text(
                                                        provider.vehicleNumber,
                                                        style:
                                                            headingTextStyle()
                                                                .copyWith(
                                                          fontSize:
                                                              getProportionateScreenWidth(
                                                                  16),
                                                        ),
                                                      ),
                                                    ),
                                                    AddressTile(
                                                      title: "Bus Id :",
                                                      subWidget: Text(
                                                        provider
                                                            .nannyModel!
                                                            .records[0]
                                                            .busNumber
                                                            .toString(),
                                                        style:
                                                            headingTextStyle()
                                                                .copyWith(
                                                          fontSize:
                                                              getProportionateScreenWidth(
                                                                  16),
                                                        ),
                                                      ),
                                                    ),
                                                    AddressTile(
                                                      title: "Route :",
                                                      subWidget: InkWell(
                                                        onTap: () {
                                                          navigationToScreen(
                                                            context,
                                                            const TripInfoScreen(),
                                                          );
                                                        },
                                                        child:
                                                            const AddressListTileNavButton(
                                                          title: "View route",
                                                        ),
                                                      ),
                                                    ),
                                                    AddressTile(
                                                      title: "Students :",
                                                      subWidget: InkWell(
                                                        onTap: () {
                                                          navigationToScreen(
                                                            context,
                                                            const StudentListScreen(),
                                                          );
                                                        },
                                                        child:
                                                            const AddressListTileNavButton(
                                                          title: "View list",
                                                        ),
                                                      ),
                                                    ),
                                                    const VerticalBox(
                                                        height: 10),
                                                    provider.driverName == null
                                                        ? const SizedBox
                                                            .shrink()
                                                        : Row(
                                                            children: [
                                                              pro.driverImageUrl ==
                                                                      null
                                                                  ? const ImageCurveContainer(
                                                                      borderRadius:
                                                                          8,
                                                                      imageRadius:
                                                                          28,
                                                                      imageUrl:
                                                                          "assets/images/profile/driver.jpg")
                                                                  : NetworkImageCurveContainer(
                                                                      borderRadius:
                                                                          8,
                                                                      imageRadius:
                                                                          28,
                                                                      imageUrl: pro
                                                                          .driverImageUrl
                                                                          .toString()),
                                                              const HorizontalBox(
                                                                  width: 8),
                                                              Column(
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .center,
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .start,
                                                                children: [
                                                                  TitleTextWidget(
                                                                    title: provider
                                                                        .driverName
                                                                        .toString(),
                                                                    fontSize:
                                                                        16,
                                                                  ),
                                                                  const SubTitleWidget(
                                                                    label:
                                                                        "Driver",
                                                                    fontSize:
                                                                        14,
                                                                  )
                                                                ],
                                                              ),
                                                            ],
                                                          ),
                                                  ],
                                                ),
                                              ),
                                            );
                                          },
                                        ),
                                        const ScanIdCard(),
                                      ],
                                    );
                            }),
                          ),
              );
            }
          }
        });
  }

  Future<dynamic> permissionDeniedDialogAllowAlways(BuildContext context) {
    return showDialog(
        barrierColor: const Color.fromRGBO(0, 0, 0, 0.3),
        context: context,
        builder: (context) => CustomDialogBox(
              child: Row(
                children: [
                  HorizontalBox(width: getProportionateScreenWidth(16)),
                  Expanded(
                      child: CustomButton(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          label: "Cancel",
                          backgroundColor: Colors.white,
                          textColor: Colors.black,
                          borderRadius: 12,
                          isEnabled: true,
                          textSize: 16,
                          verticalPadding: 12,
                          width: SizeConfig.screenWidth / 2.8)),
                  HorizontalBox(width: getProportionateScreenWidth(16)),
                  Expanded(
                      child: CustomButton(
                          onTap: () async {
                            Geolocator.openLocationSettings();
                            Navigator.pop(context);
                          },
                          label: "Open settings",
                          isEnabled: true,
                          borderRadius: 12,
                          textSize: 16,
                          verticalPadding: 12,
                          width: SizeConfig.screenWidth / 2.8)),
                  HorizontalBox(width: getProportionateScreenWidth(16)),
                ],
              ),
              title: "Permission Denied",
              subTitle:
                  "GotoZ collects location data to enable live location tracking even when the app is closed or not in use.",
            ));
  }
}

class LogoutScreen extends StatelessWidget {
  const LogoutScreen({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const TitleTextWidget(title: "Your session is expired"),
            const VerticalBox(height: 24),
            CustomButton(
                borderColor: Colors.red,
                backgroundColor: Colors.red,
                onTap: () async {
                  await ProfileProvider().logout(context);
                },
                label: "Logout",
                isEnabled: true,
                verticalPadding: 16,
                width: SizeConfig.screenWidth)
          ],
        ),
      ),
    );
  }
}
