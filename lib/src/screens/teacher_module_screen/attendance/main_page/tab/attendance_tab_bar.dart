import 'package:flutter/material.dart';

import '../../../../../api/model/attendance_history_model.dart';
import '../../../../../constants/colors.dart';
import '../../../../../constants/text_style.dart';
import '../../../../../helper/utils/date_time_format.dart';
import '../../../../../helper/utils/size_config.dart';
import 'absent_student_attendance.dart';
import 'present_students_attendance.dart';
import 'total_student_attendance_screen.dart';

class AttendanceTabBar extends StatelessWidget {
  const AttendanceTabBar({
    Key? key,
    required this.attendanceHistoryModel,
    required this.index,
    this.isLive = false,
  }) : super(key: key);
  final AttendanceHistoryModel? attendanceHistoryModel;
  final int index;
  final bool isLive;

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return DefaultTabController(
        length: 3,
        child: Scaffold(
          appBar: AppBar(
            elevation: 0,
            automaticallyImplyLeading: false,
            backgroundColor: Colors.white,
            flexibleSpace: SafeArea(
              child: Container(
                padding: const EdgeInsets.only(right: 16),
                child: Row(
                  children: <Widget>[
                    IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: const Icon(
                        Icons.arrow_back,
                        color: Colors.black,
                      ),
                    ),
                    Text(
                      "Attendance - ${dateTimeFormat(attendanceHistoryModel!.records[index].updatedAt.toString(), "dd-MMM-yyyy")}",
                      style: headingTextStyle().copyWith(fontSize: 18),
                    ),
                  ],
                ),
              ),
            ),
            bottom: TabBar(
              overlayColor:
                  MaterialStateProperty.all<Color>(Colors.transparent),
              unselectedLabelColor: const Color.fromRGBO(5, 31, 50, 0.3),
              labelColor: CustomColor.buttonBackground,
              indicatorColor: CustomColor.buttonBackground,
              indicatorSize: TabBarIndicatorSize.label,
              tabs: const [
                Tab(text: "All"),
                Tab(text: "Present"),
                Tab(text: "Absent")
              ],
            ),
          ),
          body: TabBarView(children: [
            TotalStudentAttendance(
              index: index,
              dateId: attendanceHistoryModel!.records[index].id,
            ),
            PresentStudentAttendance(
              dateId: attendanceHistoryModel!.records[index].id,
            ),
            AbsentStudentAttendance(
              dateId: attendanceHistoryModel!.records[index].id,
            )
          ]),
        ));
  }
}
