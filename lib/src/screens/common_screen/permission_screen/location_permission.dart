import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../helper/utils/image_url_generate.dart';
import '../../../helper/utils/location_data.dart';
import '../../../helper/utils/navigation.dart';
import '../../../helper/utils/size_config.dart';
import '../../../widgets/custom_widgets/box/horizontal_box.dart';
import '../../../widgets/custom_widgets/box/vertical_box.dart';
import '../../../widgets/custom_widgets/button/custom_button.dart';
import '../../../widgets/custom_widgets/dialog/custom_dialog.dart';
import '../../../widgets/custom_widgets/text/sub_title_text.dart';
import '../../../widgets/custom_widgets/text/title_text.dart';

class LocationPermissionScreen extends StatefulWidget {
  const LocationPermissionScreen({Key? key, required this.nextScreen})
      : super(key: key);
  final Widget nextScreen;

  @override
  State<LocationPermissionScreen> createState() =>
      _LocationPermissionScreenState();

  void permissionDeniedDialog(BuildContext context) {}
}

class _LocationPermissionScreenState extends State<LocationPermissionScreen>
    with WidgetsBindingObserver {
  final Permission _permission = Permission.location;
  final bool _checkingPermission = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) async {
    super.didChangeAppLifecycleState(state);
    if (state == AppLifecycleState.resumed) {
      PermissionStatus status = await LocationData().getLocationStatus();
      if (status == PermissionStatus.granted) {
        LocationData().determinePosition();
        replacementScreen(context, widget.nextScreen);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SizedBox(
          width: SizeConfig.screenWidth,
          child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                VerticalBox(height: getProportionateScreenHeight(4)),
                TitleTextWidget(
                  title: "Turn on \nyour location",
                  textAlign: TextAlign.center,
                  fontWeight: FontWeight.w600,
                  fontSize: getProportionateScreenWidth(30),
                ),
                Image.asset(
                  generateIconsUrl('location_service.png'),
                  height: getProportionateScreenHeight(208),
                  width: getProportionateScreenWidth(169),
                  fit: BoxFit.contain,
                ),
                const SubTitleWidget(
                  label: "This app uses location to improve your \nservices ",
                  textAlign: TextAlign.center,
                ),
                VerticalBox(height: getProportionateScreenHeight(24)),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: CustomButton(
                      borderRadius: 16,
                      onTap: () async {
                        PermissionStatus status =
                            await LocationData().getLocationStatus();
                        if (status == PermissionStatus.permanentlyDenied) {
                          permissionDeniedDialog(context);
                        } else if (status == PermissionStatus.denied) {
                        } else if (status == PermissionStatus.granted) {
                          LocationData().determinePosition();
                          replacementScreen(context, widget.nextScreen);
                        }
                      },
                      label: "Enable location",
                      isEnabled: true,
                      verticalPadding: 16,
                      width: SizeConfig.screenWidth),
                )
              ]),
        ),
      ),
    );
  }

  Future<dynamic> permissionDeniedDialog(BuildContext context) {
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
                            openAppSettings();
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
                  "Permission is denied.Please allow permission from app settings",
            ));
  }
}
