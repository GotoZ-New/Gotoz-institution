import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../api/model/attendance_history_model.dart';
import '../../../../constants/colors.dart';
import '../../../../constants/text_style.dart';
import '../../../../helper/utils/date_time_format.dart';
import '../../../../helper/utils/size_config.dart';
import '../../../../widgets/custom_widgets/box/horizontal_box.dart';
import '../../../../widgets/custom_widgets/box/vertical_box.dart';
import '../../../../widgets/custom_widgets/circular_progress_bar/circular_percentage_indicator.dart';
import 'tab/attendance_tab_bar.dart';

class AttendanceCard extends StatelessWidget {
  const AttendanceCard({
    Key? key,
    required this.attendance,
    required this.index,
    this.isLive = false,
  }) : super(key: key);

  final AttendanceHistoryModel? attendance;
  final int index;
  final bool isLive;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        top: getProportionateScreenHeight(16),
        left: getProportionateScreenHeight(16),
        right: getProportionateScreenHeight(16),
      ),
      child: InkWell(
        onTap: () {
          Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => AttendanceTabBar(
                    attendanceHistoryModel: attendance, index: index),
              ));
        },
        child: Container(
          width: double.maxFinite,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              boxShadow: const [
                BoxShadow(
                  color: Color.fromRGBO(5, 31, 50, 0.08),
                  blurRadius: 20,
                  offset: Offset(
                    0,
                    4,
                  ),
                )
              ],
              color: Colors.white),
          child: Padding(
            padding: const EdgeInsets.only(left: 16, right: 16, top: 10),
            child: Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const VerticalBox(height: 10),
                    Text(
                      dateTimeFormat(
                          attendance!.records[index].updatedAt.toString(),
                          "dd-MMM-yyyy"),
                      style: subTitleStyle().copyWith(
                          letterSpacing: 0.4,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: CustomColor.buttonBackground),
                    ),
                    const VerticalBox(height: 17),
                    Row(
                      children: [
                        const Icon(
                          Iconsax.user_tick,
                          color: Color.fromRGBO(5, 31, 50, 0.5),
                        ),
                        const HorizontalBox(width: 20),
                        Text("Present: ",
                            style: subTitleStyle().copyWith(
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: const Color.fromRGBO(5, 31, 50, 0.5))),
                        Text(
                            attendance!.records[index].numberOfPresent.length <
                                    10
                                ? "0" +
                                    attendance!
                                        .records[index].numberOfPresent.length
                                        .toString()
                                : attendance!
                                    .records[index].numberOfPresent.length
                                    .toString(),
                            style: subTitleStyle().copyWith(
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: const Color.fromRGBO(5, 31, 50, 0.5))),
                      ],
                    ),
                    const VerticalBox(height: 17),
                    Row(
                      children: [
                        const Icon(
                          Iconsax.user_remove,
                          color: Color.fromRGBO(5, 31, 50, 0.5),
                        ),
                        const HorizontalBox(width: 20),
                        Text(
                          "Absent:",
                          style: subTitleStyle().copyWith(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: const Color.fromRGBO(5, 31, 50, 0.5)),
                        ),
                        const HorizontalBox(width: 5),
                        Text(
                            attendance!.records[index].numberOfAbsent.length <
                                    10
                                ? "0" +
                                    attendance!
                                        .records[index].numberOfAbsent.length
                                        .toString()
                                : attendance!
                                    .records[index].numberOfAbsent.length
                                    .toString(),
                            style: subTitleStyle().copyWith(
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: const Color.fromRGBO(5, 31, 50, 0.5))),
                      ],
                    ),
                    const VerticalBox(height: 25),
                  ],
                ),
                const Spacer(),
                CircularPercentIndicator(
                    animation: true,
                    radius: 50,
                    lineWidth: 15,
                    percent: ((attendance!.records[index].numberOfPresent.length / (attendance!.records[index].numberOfPresent.length + attendance!.records[index].numberOfAbsent.length)) * 100 / 100) > 1.0
                        ? 1
                        : ((attendance!.records[index].numberOfPresent.length /
                                (attendance!.records[index].numberOfPresent.length +
                                    attendance!.records[index].numberOfAbsent
                                        .length)) *
                            100 /
                            100),
                    center: Text((((attendance!.records[index].numberOfPresent.length / (attendance!.records[index].numberOfPresent.length + attendance!.records[index].numberOfAbsent.length)) * 100).isNaN
                            ? 0
                            : ((attendance!.records[index].numberOfPresent.length / (attendance!.records[index].numberOfPresent.length + attendance!.records[index].numberOfAbsent.length)) * 100).round().toString() +
                                "%")
                        .toString()),
                    circularStrokeCap: CircularStrokeCap.round,
                    progressColor: ((attendance!.records[index].numberOfPresent.length /
                                    (attendance!.records[index].numberOfPresent.length + attendance!.records[index].numberOfAbsent.length)) *
                                100) >
                            50
                        ? const Color.fromRGBO(94, 173, 57, 1)
                        : const Color.fromRGBO(216, 62, 62, 1)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
