import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:provider/provider.dart';

import '../../../constants/colors.dart';
import '../../../constants/text_style.dart';
import '../../../helper/utils/camera_permission.dart';
import '../../../helper/utils/size_config.dart';
import '../../../provider/nanny/nanny_provider.dart';
import '../../../widgets/custom_widgets/box/horizontal_box.dart';
import '../../../widgets/custom_widgets/button/custom_button.dart';
import '../../../widgets/custom_widgets/button/slide_action_button.dart';
import '../../../widgets/custom_widgets/dialog/custom_dialog.dart';
import '../../../widgets/custom_widgets/dialog/start_slider_dialog.dart';
import '../../../widgets/custom_widgets/text/status_icon.dart';
import '../../../widgets/custom_widgets/tile/address_tile.dart';
import '../scan/nanny_qr_code_scan_screen.dart';

class ScanIdCard extends StatelessWidget {
  const ScanIdCard({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: DecoratedBox(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: const Color.fromRGBO(254, 252, 252, 1)),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 16.0),
            child: Column(
              children: [
                Stack(
                  children: [
                    const IdScanButton(),
                    Consumer<NannyProvider>(builder: (context, provider, _) {
                      return provider.isSlideToStart
                          ? const SizedBox.shrink()
                          : Positioned(
                              top: 0,
                              right: 0,
                              left: 0,
                              bottom: 0,
                              child: Container(
                                  color: Colors.white.withOpacity(0.6)));
                    }),
                  ],
                ),
                const BusStatusMessage(),
                Consumer<NannyProvider>(builder: (context, provider, _) {
                  return !provider.isSlideToStart
                      ? Builder(
                          builder: (context) {
                            final GlobalKey<SlideActionState> _key =
                                GlobalKey();
                            return Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: SlideAction(
                                sliderRotate: false,
                                textColor: CustomColor.buttonBackground,
                                innerColor: Colors.white,
                                backgroundColor: CustomColor.buttonBackground,
                                outerColor:
                                    const Color.fromRGBO(5, 31, 50, 0.1),
                                borderRadius: 12,
                                submittedIcon: const Icon(Icons.check,
                                    color: Colors.black),
                                sliderButtonIcon: const Icon(
                                  Icons.arrow_forward_ios_rounded,
                                  color: Colors.black,
                                ),
                                key: _key,
                                text: "Slide to start trip",
                                secondaryTextColor: Colors.white,
                                onSubmit: () async {
                                  await startSliderDialog(context);
                                },
                                secondaryText: 'On Trip',
                                buttonHighlightColor: CustomColor.yellowColor,
                              ),
                            );
                          },
                        )
                      : Builder(
                          builder: (context) {
                            final GlobalKey<SlideActionState> _key =
                                GlobalKey();
                            return Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: SlideAction(
                                sliderRotate: false,
                                innerColor: CustomColor.yellowColor,
                                textColor: Colors.white,
                                highlightColor: Colors.white,
                                outerColor: CustomColor.buttonBackground,
                                secondaryTextColor:
                                    CustomColor.buttonBackground,
                                backgroundColor: CustomColor.greenColor,
                                borderRadius: 12,
                                submittedIcon: const Icon(Icons.check,
                                    color: Colors.black),
                                sliderButtonIcon: const Icon(
                                  Icons.arrow_forward_ios_rounded,
                                  color: Colors.black,
                                ),
                                key: _key,
                                text: "Slide to cancel trip",
                                onSubmit: () async {
                                  await startSliderDialog(context);
                                },
                                secondaryText: 'Complete Trip',
                                buttonHighlightColor: Colors.white,
                              ),
                            );
                          },
                        );
                }),
              ],
            ),
          )),
    );
  }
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
                        label: "DENY",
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
                        label: "ACCEPT",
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

class BusStatusMessage extends StatelessWidget {
  const BusStatusMessage({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: AddressTile(
          title: "Bus status :",
          subWidget: Consumer<NannyProvider>(builder: (context, provider, _) {
            return provider.isSlideToStart
                ? InkWell(
                    onTap: () async {},
                    child: StatusIcon(
                        bgIconColor: CustomColor.greenColor,
                        textColor: CustomColor.buttonBackground,
                        iconData: Icons.check,
                        statusString: "Online"),
                  )
                : InkWell(
                    onTap: () async {
                      provider.start();
                    },
                    child: const StatusIcon(
                        bgIconColor: Color.fromRGBO(182, 73, 73, 1),
                        textColor: Color.fromRGBO(216, 62, 62, 1),
                        iconData: Icons.close,
                        statusString: "Offline"),
                  );
          })),
    );
  }
}

class IdScanButton extends StatelessWidget {
  const IdScanButton({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: SizeConfig.screenWidth,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 16, bottom: 16),
            child: Text(
              "Tap to scan QR code",
              style: headingTextStyle()
                  .copyWith(fontSize: getProportionateScreenWidth(16)),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: CustomColor.backgroundColor,
                border: Border.all(
                    width: 1, color: const Color.fromRGBO(0, 0, 0, 0.08))),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: CustomColor.backgroundColor,
                  border: Border.all(
                      width: 1, color: const Color.fromRGBO(0, 0, 0, 0.08))),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: CustomColor.backgroundColor,
                    border: Border.all(
                        width: 1, color: const Color.fromRGBO(0, 0, 0, 0.08))),
                child: InkWell(
                  onTap: () async {
                    //  await viewListDialog(context);

                    await CameraPermission().requestCameraPermission(
                        context, const NannyQRScanner());
                  },
                  child: Container(
                    padding: const EdgeInsets.all(40),
                    decoration: const BoxDecoration(
                        boxShadow: [
                          BoxShadow(
                              color: Color.fromRGBO(31, 32, 6, 0.08),
                              offset: Offset(0, 20),
                              blurRadius: 20)
                        ],
                        shape: BoxShape.circle,
                        color: Color.fromRGBO(255, 207, 47, 1)),
                    child: Text(
                      "ID\nScan",
                      style: headingTextStyle().copyWith(fontSize: 24),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
