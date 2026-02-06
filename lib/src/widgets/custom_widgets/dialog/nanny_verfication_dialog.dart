import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../api/model/nanny_attendance_model.dart';
import '../../../constants/api_url.dart';
import '../../../constants/colors.dart';
import '../../../constants/text_style.dart';
import '../../../helper/utils/date_time_format.dart';
import '../../../helper/utils/navigation.dart';
import '../../../helper/utils/size_config.dart';
import '../../../screens/gate_keeper_screen/gate_keeper_main_screen.dart';
import '../box/vertical_box.dart';
import '../button/custom_button.dart';

class NannyVerificationDialog extends StatefulWidget {
  const NannyVerificationDialog({Key? key, required this.attendanceDataModel})
      : super(key: key);
  final NannyNotificationModel attendanceDataModel;
  @override
  _NannyVerificationDialogState createState() =>
      _NannyVerificationDialogState();
}

class _NannyVerificationDialogState extends State<NannyVerificationDialog> {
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

    return Container(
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
              "assets/icons/circle_tick.png",
              height: getProportionateScreenHeight(74),
              width: getProportionateScreenWidth(74),
            ),
            SizedBox(
              height: getProportionateScreenHeight(16),
            ),
            Align(
                alignment: Alignment.center,
                child: Text(
                  "Verification Successful",
                  style: GoogleFonts.outfit(
                      textStyle: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: CustomColor.buttonBackground,
                  )),
                )),
            SizedBox(
              height: getProportionateScreenHeight(24),
            ),
            VerificationSuccessCard(
              isImage: widget.attendanceDataModel.records.isImage,
              name: widget.attendanceDataModel.records.nannyName,
              idNo: widget.attendanceDataModel.records.employeeId,
              date: dateTimeFormat(
                  widget.attendanceDataModel.records.scanTiming.toString(),
                  "dd/MM/yyyy"),
              studentphoto:
                  widget.attendanceDataModel.records.imageFilename == ""
                      ? ""
                      : widget.attendanceDataModel.records.imageFilename,
              time: dateTimeFormat(
                  widget.attendanceDataModel.records.scanTiming.toString(),
                  "hh:mm aa"),
            ),
            CustomButton(
                onTap: () {
                  replacementScreen(context, const GateKeeperMainScreen());
                },
                label: "Close",
                isEnabled: true,
                verticalPadding: 10,
                borderRadius: 12,
                width: SizeConfig.screenWidth)
          ],
        ),
      ),
    );
  }
}

class VerificationSuccessCard extends StatelessWidget {
  const VerificationSuccessCard({
    Key? key,
    required this.name,
    required this.idNo,
    required this.date,
    required this.studentphoto,
    required this.time,
    required this.isImage,
  }) : super(key: key);

  final String name;
  final String idNo;
  final String date;
  final String time;
  final String? studentphoto;
  final bool isImage;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(
              horizontal: getProportionateScreenHeight(10)),
          child: Container(
            height: getProportionateScreenHeight(200),
            width: double.maxFinite,
            decoration: BoxDecoration(
                border: Border.all(color: Colors.white),
                borderRadius: BorderRadius.circular(23),
                color: Colors.white),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: SizedBox(
                        child: Column(
                          children: [
                            SizedBox(
                              height: getProportionateScreenHeight(10),
                            ),
                            Row(
                              children: [
                                const Expanded(
                                    flex: 1,
                                    child: VerificationText(
                                        verificationText: "Name:")),
                                Expanded(
                                    flex: 2,
                                    child: Text(name,
                                        style: subTitleStyle().copyWith(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w500,
                                            color: const Color.fromRGBO(
                                                5, 31, 50, 1)))),
                              ],
                            ),
                            SizedBox(
                              height: getProportionateScreenHeight(10),
                            ),
                            Row(
                              children: [
                                const Expanded(
                                    flex: 1,
                                    child: VerificationText(
                                        verificationText: "Id no:")),
                                Expanded(
                                  flex: 2,
                                  child: Text(idNo,
                                      style: subTitleStyle().copyWith(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w500,
                                          color: const Color.fromRGBO(
                                              5, 31, 50, 1))),
                                )
                              ],
                            ),
                            SizedBox(
                              height: getProportionateScreenHeight(10),
                            ),
                            Row(
                              children: [
                                const Expanded(
                                    flex: 1,
                                    child: VerificationText(
                                        verificationText: "Date :")),
                                Expanded(
                                  flex: 2,
                                  child: Text(date,
                                      style: subTitleStyle().copyWith(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w500,
                                          color: const Color.fromRGBO(
                                              5, 31, 50, 1))),
                                ),
                              ],
                            ),
                            const VerticalBox(height: 10),
                            Row(
                              children: [
                                const Expanded(
                                    flex: 1,
                                    child: VerificationText(
                                        verificationText: "Time :")),
                                Expanded(
                                  flex: 2,
                                  child: Text(time,
                                      style: subTitleStyle().copyWith(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w500,
                                          color: const Color.fromRGBO(
                                              5, 31, 50, 1))),
                                )
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                    isImage
                        ? Padding(
                            padding: const EdgeInsets.only(right: 8.0),
                            child: ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: SizedBox.fromSize(
                                    size: const Size.fromRadius(46),
                                    child: Image.network(
                                      APIUrl.imageBaseUrl + studentphoto!,
                                      height: 90,
                                      fit: BoxFit.cover,
                                    ))),
                          )
                        : const SizedBox.shrink()
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class VerificationText extends StatelessWidget {
  const VerificationText({Key? key, required this.verificationText})
      : super(key: key);
  final String verificationText;

  @override
  Widget build(BuildContext context) {
    return Text(verificationText,
        style: GoogleFonts.outfit(
            textStyle: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: Color.fromRGBO(5, 31, 50, 0.7))));
  }
}
