import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:iconsax/iconsax.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:locus_school/src/screens/common_screen/no_internet_screen.dart';
import 'package:provider/provider.dart';

import '../../../constants/colors.dart';
import '../../../constants/text_style.dart';
import '../../../helper/utils/size_config.dart';
import '../../../provider/attendance/manual_scan_provider.dart';
import '../../../provider/attendance/qr_scan_provider.dart';
import '../../../widgets/custom_widgets/box/vertical_box.dart';
import '../../../widgets/custom_widgets/button/custom_button.dart';

class NannyManualStudentIdScan extends StatelessWidget {
  const NannyManualStudentIdScan({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // var studentScanProvider=Provider.of<ScanStudentProvider>(context);

    return WillPopScope(
      onWillPop: () async {
        context.read<QRScanProvider>().changeScanStatus(true);
        Navigator.pop(context);
        return true;
      },
      child: Provider.of<InternetConnectionStatus>(context) ==
              InternetConnectionStatus.disconnected
          ? const NoInternetScreen()
          : Scaffold(
              backgroundColor: Colors.white,
              appBar: AppBar(
                leading: IconButton(
                    onPressed: () {
                      context.read<QRScanProvider>().changeScanStatus(true);
                      Navigator.pop(context);
                    },
                    icon: const Icon(Icons.arrow_back_rounded)),
                title: const Text("Id Scan"),
                elevation: 0.5,
              ),
              body: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    const VerticalBox(
                      height: 10,
                    ),
                    Consumer<ManualScanProvider>(
                        builder: (context, provider, _) {
                      return CustomTextfield(
                          onTap: () {},
                          textCaptialization: TextCapitalization.characters,
                          text: "Enter Id number",
                          onChanged: (value) {
                            provider.idChanged(value);
                          });
                    }),
                    // const VerticalBox(
                    //   height: 30,
                    // ),
                    // const CustomPhotoScan(),
                    // const VerticalBox(
                    //   height: 117,
                    // ),
                    const Spacer(),
                    Consumer<ManualScanProvider>(
                        builder: (context, provider, _) {
                      return CustomButton(
                          onTap: () {
                            FocusScope.of(context).unfocus();
                            provider.manualScan(context);
                          },
                          label: "Verify",
                          isEnabled: provider.isVerifyButtonEnabled,
                          verticalPadding: 18,
                          width: SizeConfig.screenWidth);
                    }),
                    const VerticalBox(height: 120),
                    const Spacer(),
                  ],
                ),
              ),
            ),
    );
  }
}

class CustomTextfield extends StatelessWidget {
  final ValueChanged<String> onChanged;
  final VoidCallback onTap;
  final String text;
  final TextCapitalization textCaptialization;

  const CustomTextfield(
      {Key? key,
      required this.onTap,
      required this.text,
      required this.onChanged,
      this.textCaptialization = TextCapitalization.none})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          text,
          style: subTitleStyle().copyWith(color: CustomColor.subTitle),
        ),
        const SizedBox(
          height: 08,
        ),
        Container(
          height: getProportionateScreenHeight(60),
          width: double.maxFinite,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: Colors.white,
          ),
          child: TextFormField(
            onTap: onTap,
            onChanged: onChanged,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            inputFormatters: textCaptialization == TextCapitalization.characters
                ? [
                    FilteringTextInputFormatter(RegExp("[A-Z 0-9]"),
                        allow: true),
                  ]
                : [],
            textCapitalization: textCaptialization,
            style: TextStyle(
              color: CustomColor.buttonBackground,
            ),
            decoration: InputDecoration(
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(
                  color: CustomColor.textFieldBorderColor,
                ),
              ),
              border: InputBorder.none,
              errorBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: Colors.transparent),
                borderRadius: BorderRadius.circular(15),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: Colors.transparent),
                borderRadius: BorderRadius.circular(15),
              ),
              contentPadding:
                  const EdgeInsets.only(top: 10, bottom: 0, left: 10),
              focusedBorder:
                  OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
        ),
      ],
    );
  }
}

class CustomPhotoScan extends StatelessWidget {
  const CustomPhotoScan({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Photo",
            style: subTitleStyle().copyWith(color: CustomColor.subTitle)),
        const VerticalBox(height: 10),
        InkWell(
          onTap: () {
            // studentScanProvider.pickedImage==null?  studentScanProvider.pickImage(ImageSource.camera):null;
          },
          child: Container(
              height: getProportionateScreenHeight(231),
              width: double.maxFinite,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.white,
                  border:
                      Border.all(color: const Color.fromRGBO(5, 31, 50, 0.3))),
              child: const Icon(
                Iconsax.camera5,
                color: Color.fromRGBO(5, 31, 50, 0.4),
                size: 50,
              )
              // child: studentScanProvider.pickedImage == null
              // ? Icon(
              //     Iconsax.camera5,
              //     color: Color.fromRGBO(5, 31, 50, 0.4),
              //     size: 50,
              //   )
              //     : ClipRRect(
              //         borderRadius: BorderRadius.circular(15),
              //         child: Image.file(
              //           studentScanProvider.pickedImage!,
              //           fit: BoxFit.cover,
              //         )),
              ),
        ),
      ],
    );
  }
}
