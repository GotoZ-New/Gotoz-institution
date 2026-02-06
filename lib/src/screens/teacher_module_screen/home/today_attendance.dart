import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../constants/text_style.dart';
import '../../../helper/utils/navigation.dart';
import '../../../helper/utils/size_config.dart';
import '../../../provider/teacher_provider/teacher_main_provider.dart';
import '../../../widgets/custom_widgets/box/vertical_box.dart';
import 'attendance_card.dart';
import 'today_attendance/today_attendance_tab_bar.dart';

class TodayAttendanceCard extends StatelessWidget {
  const TodayAttendanceCard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const VerticalBox(height: 11),
          Stack(
            children: [
              Column(
                children: [
                  Container(
                    height: getProportionateScreenHeight(20),
                    color: Colors.transparent,
                  ),
                  InkWell(
                    onTap: () {
                      navigationToScreen(
                          context, const TodayAttendanceTabBar());
                    },
                    child: RealTimeAttendanceCard(
                      present: context
                          .read<TeacherMainProvider>()
                          .presentStudentIdList
                          .length,
                      absent: context
                                  .read<TeacherMainProvider>()
                                  .completeAttendanceModel ==
                              null
                          ? 0
                          : context
                              .read<TeacherMainProvider>()
                              .completeAttendanceModel!
                              .records
                              .length,
                      circularRadius: 55,
                      circularLineWidth: 15,
                    ),
                  ),
                ],
              ),
              Center(
                child: Container(
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: const [
                        BoxShadow(
                          color: Color.fromRGBO(5, 31, 50, 0.08),
                          blurRadius: 15.0,
                          spreadRadius: 5.0,
                          offset: Offset(
                            5.0,
                            5.0,
                          ),
                        )
                      ],
                      color: Colors.white),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Text(
                      context.read<TeacherMainProvider>().className.toString(),
                      style: headingTextStyle().copyWith(fontSize: 16),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
