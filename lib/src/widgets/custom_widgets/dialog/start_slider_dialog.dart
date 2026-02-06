import 'dart:ui';

import 'package:flutter/material.dart';
import '../../../constants/colors.dart';
import '../../../provider/nanny/nanny_provider.dart';
import '../../../screens/nanny_screen/tab/student_bus_status_page.dart';
import 'package:provider/provider.dart';

import '../../../helper/utils/image_url_generate.dart';
import '../../../helper/utils/size_config.dart';
import '../box/vertical_box.dart';
import '../button/custom_button.dart';
import '../text/sub_title_text.dart';
import '../text/title_text.dart';

Future<dynamic> startSliderDialog(BuildContext mainContext) {
  return showDialog(
      barrierColor: const Color.fromRGBO(0, 0, 0, 0.3),
      context: mainContext,
      barrierDismissible: false,
      builder: (context) => BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 1, sigmaY: 1),
            child: Dialog(
              insetPadding: EdgeInsets.symmetric(
                  horizontal: getProportionateScreenWidth(16)),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 0,
              child: SizedBox(
                width: SizeConfig.screenWidth,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Align(
                      alignment: Alignment.centerRight,
                      child: IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () {
                          var isSlide = context.read<NannyProvider>();

                          isSlide.cancelStatus();

                          Navigator.pop(context);
                        },
                      ),
                    ),
                    const VerticalBox(height: 22),
                    Consumer<NannyProvider>(builder: (context, provider, _) {
                      return Image.asset(
                        generateIconsUrl(provider.isSlideToStart
                            ? "end_trip.png"
                            : "start_trip.png"),
                        height: getProportionateScreenHeight(86),
                      );
                    }),
                    const VerticalBox(height: 16),
                    const SubTitleWidget(
                      label: 'Are you sure that you want to',
                      textAlign: TextAlign.center,
                    ),
                    Consumer<NannyProvider>(builder: (context, provider, _) {
                      return TitleTextWidget(
                        title: provider.isSlideToStart
                            ? '"stop your trip"'
                            : '“start your trip”',
                      );
                    }),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 24.0),
                      child: Row(
                        children: [
                          Expanded(
                              child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 24, vertical: 24),
                            child: Consumer<NannyProvider>(
                                builder: (context, provider, _) {
                              return CustomButton(
                                  onTap: () {
                                    Navigator.of(context).pop();
                                    if (provider.isSlideToStart) {
                                      provider.slideToEnd(mainContext);
                                    } else {
                                      provider.startTrip(mainContext);
                                    }
                                  },
                                  label: provider.isSlideToStart
                                      ? "Stop Trip"
                                      : "Start Trip",
                                  backgroundColor: provider.isSlideToStart
                                      ? CustomColor.redColor
                                      : CustomColor.greenColor,
                                  textColor: Colors.white,
                                  borderRadius: 12,
                                  borderColor: provider.isSlideToStart
                                      ? CustomColor.errorStatusColor
                                      : CustomColor.greenColor,
                                  isEnabled: true,
                                  textSize: 16,
                                  verticalPadding: 16,
                                  horizontalPadding: 16,
                                  width: SizeConfig.screenWidth);
                            }),
                          )),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ));
}

Future<dynamic> viewListDialog(BuildContext mainContext) {
  return showDialog(
      barrierColor: const Color.fromRGBO(0, 0, 0, 0.3),
      context: mainContext,
      barrierDismissible: false,
      builder: (context) => BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 1, sigmaY: 1),
            child: Dialog(
              insetPadding: EdgeInsets.symmetric(
                  horizontal: getProportionateScreenWidth(16)),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 0,
              child: SizedBox(
                width: SizeConfig.screenWidth,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Align(
                      alignment: Alignment.centerRight,
                      child: IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () {
                          var isSlide = context.read<NannyProvider>();

                          isSlide.cancelStatus();

                          Navigator.pop(context);
                        },
                      ),
                    ),
                    const VerticalBox(height: 22),
                    Consumer<NannyProvider>(builder: (context, provider, _) {
                      return Image.asset(
                        generateIconsUrl("view_list.png"),
                        height: getProportionateScreenHeight(86),
                      );
                    }),
                    const VerticalBox(height: 16),
                    const SubTitleWidget(
                      label:
                          'Not all students are scanned. Please \nscan every student to close trip',
                      textAlign: TextAlign.center,
                    ),
                    // Consumer<NannyProvider>(builder: (context, provider, _) {
                    //   return TitleTextWidget(
                    //     title: provider.isSlideToStart
                    //         ? '"stop your trip"'
                    //         : '“start your trip”',
                    //   );
                    // }),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 24.0),
                      child: Row(
                        children: [
                          Expanded(
                              child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 24, vertical: 24),
                            child: Consumer<NannyProvider>(
                                builder: (context, provider, _) {
                              return CustomButton(
                                  onTap: () {
                                    Navigator.of(context).pop();
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                const StudentBusStatus()));
                                    // if (provider.isSlideToStart) {
                                    //   provider.slideToEnd(mainContext);
                                    // } else {
                                    //   provider.startTrip(mainContext);
                                    // }
                                  },
                                  label: "View list",
                                  backgroundColor: CustomColor.buttonBackground,
                                  textColor: Colors.white,
                                  borderRadius: 12,
                                  borderColor: provider.isSlideToStart
                                      ? CustomColor.errorStatusColor
                                      : CustomColor.greenColor,
                                  isEnabled: true,
                                  textSize: 16,
                                  verticalPadding: 16,
                                  horizontalPadding: 16,
                                  width: SizeConfig.screenWidth);
                            }),
                          )),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ));
}
