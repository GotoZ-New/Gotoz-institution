import 'package:flutter/material.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:intl/intl.dart';
import 'package:locus_school/src/screens/common_screen/no_internet_screen.dart';
import 'package:locus_school/src/screens/common_screen/no_records.dart';
import 'package:provider/provider.dart';

import '../../../../constants/colors.dart';
import '../../../../helper/utils/date_time_format.dart';
import '../../../../helper/utils/navigation.dart';
import '../../../../helper/utils/size_config.dart';
import '../../../../provider/attendance/teacher_scan_provider.dart';
import '../../../../widgets/custom_widgets/loaders/loader.dart';
import '../../../../widgets/custom_widgets/text/title_text.dart';
import '../../attendance/main_page/student_card.dart';
import 'student_live_attendance.dart';
import 'today_absent_attendance_tab_bar.dart';
import 'today_present_attendance_tab_bar.dart';

class TodayAttendanceTabBar extends StatefulWidget {
  const TodayAttendanceTabBar({
    Key? key,
    this.isLive = false,
  }) : super(key: key);

  final bool isLive;

  @override
  State<TodayAttendanceTabBar> createState() => _TodayAttendanceTabBarState();
}

class _TodayAttendanceTabBarState extends State<TodayAttendanceTabBar> {
  late String currentDate;
  getCurrentDate() {
    DateTime now = DateTime.now();
    String formattedDate = DateFormat('dd-MMM-yyyy').format(now);
    currentDate = formattedDate.toString();
  }

  @override
  void initState() {
    getCurrentDate();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return Provider.of<InternetConnectionStatus>(context) ==
            InternetConnectionStatus.disconnected
        ? const NoInternetScreen()
        : DefaultTabController(
            length: 3,
            child: Scaffold(
              appBar: AppBar(
                elevation: 0,
                automaticallyImplyLeading: true,
                leadingWidth: 30,
                backgroundColor: Colors.white,
                toolbarHeight: 60,
                title: Text("Attendance - $currentDate"),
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
              body: const TabBarView(children: [
                TodayAttendanceAllTabBar(),
                TodayAttendancePresentTabBar(),
                TodayAttendanceAbsentTabBar()
              ]),
              // body: TabBarView(children: [
              //   TotalStudentAttendance(
              //     index: widget.index,
              //     dateId: widget.attendanceHistoryModel!.records[widget.index].id,
              //   ),
              //   PresentStudentAttendance(
              //     dateId: widget.attendanceHistoryModel!.records[widget.index].id,
              //   ),
              //   AbsentStudentAttendance(
              //     dateId: widget.attendanceHistoryModel!.records[widget.index].id,
              //   )
              // ]),
            ));
  }
}

class TodayAttendanceAllTabBar extends StatelessWidget {
  const TodayAttendanceAllTabBar({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
        future: Provider.of<TeacherScanProvider>(context, listen: false)
            .getCompletedStudentDetails(),
        builder: (context, dataSnapshot) {
          if (dataSnapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: Loader(),
            );
          } else {
            if (dataSnapshot.error != null) {
              return const Center(
                child: Text('An error occured'),
              );
            } else {
              return Consumer<TeacherScanProvider>(
                builder: (context, pro, child) => pro
                            .completeAttendanceModel!.records.isEmpty ||
                        pro.completeAttendanceModel!.records.isEmpty
                    ? const NoRecordScreen()
                    : Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: ListView.builder(
                          itemCount:
                              pro.completeAttendanceModel!.records.length,
                          itemBuilder: (context, i) => Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              i == 0
                                  ? Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 8.0),
                                      child: TitleTextWidget(
                                          title:
                                              "Total-${pro.completeAttendanceModel!.records.length}"),
                                    )
                                  : const SizedBox.shrink(),
                              InkWell(
                                onTap: () {
                                  navigationToScreen(
                                      context,
                                      LiveAttendanceStudent(
                                          isLive: pro
                                                      .completeAttendanceModel!
                                                      .records[i]
                                                      .classAttendance ==
                                                  "present"
                                              ? true
                                              : false,
                                          date: getCurrentDate("yyyy-MM-dd"),
                                          institutionId: pro
                                              .completeAttendanceModel!
                                              .records[i]
                                              .institutionId,
                                          studentId: pro
                                              .completeAttendanceModel!
                                              .records[i]
                                              .id
                                              .toString(),
                                          record: pro.completeAttendanceModel!
                                              .records[i]));
                                },
                                child: StudentCard(
                                  isImage: pro.completeAttendanceModel!
                                      .records[i].isImage,
                                  studentImage: pro.completeAttendanceModel!
                                      .records[i].imageFilename,
                                  studentName: pro.completeAttendanceModel!
                                      .records[i].studentName,
                                  isAbsent: pro.completeAttendanceModel!
                                              .records[i].classAttendance ==
                                          "present"
                                      ? false
                                      : pro.completeAttendanceModel!.records[i]
                                                  .classAttendance ==
                                              null
                                          ? true
                                          : true,
                                  isNav: pro.completeAttendanceModel!.records[i]
                                              .classAttendance ==
                                          "present"
                                      ? true
                                      : false,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
              );
            }
          }
        });
  }
}
