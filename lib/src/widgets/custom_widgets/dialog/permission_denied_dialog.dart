import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../helper/utils/size_config.dart';
import '../box/horizontal_box.dart';
import '../button/custom_button.dart';
import 'custom_dialog.dart';

class PermissionDeniedDialog extends StatelessWidget {
  const PermissionDeniedDialog({super.key});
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

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return Container();
  }
}
