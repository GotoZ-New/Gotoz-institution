import 'package:flutter/material.dart';

import '../../../helper/utils/size_config.dart';
import '../../../provider/attendance/manual_scan_provider.dart';
import '../button/custom_button.dart';

class VerificationFailedDialog extends StatelessWidget {
  const VerificationFailedDialog(
      {super.key, this.status = "Verification Failed", this.isBack = false});
  final String status;
  final bool isBack;
  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return Dialog(
      insetPadding: const EdgeInsets.all(20),
      elevation: 0,
      backgroundColor: Colors.transparent,
      child: contentBox(context),
    );
  }

  contentBox(context) {
    SizeConfig().init(context);

    return WillPopScope(
      onWillPop: () async {
        return false;
      },
      child: Container(
        // height: getProportionateScreenHeight(430),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: Colors.white,
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.start,
            children: <Widget>[
              Image.asset(
                "assets/icons/circle_cancel.png",
                height: getProportionateScreenHeight(74),
                width: getProportionateScreenWidth(74),
              ),
              SizedBox(
                height: getProportionateScreenHeight(16),
              ),
              Align(
                  alignment: Alignment.center,
                  child: Text(
                    status,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 18),
                  )),
              SizedBox(
                height: getProportionateScreenHeight(24),
              ),
              CustomButton(
                  onTap: () async {
                    ManualScanProvider().goBackScan(context, isback: isBack);
                  },
                  label: "Close",
                  isEnabled: true,
                  verticalPadding: 10,
                  borderRadius: 12,
                  width: SizeConfig.screenWidth)
            ],
          ),
        ),
      ),
    );
  }
}
