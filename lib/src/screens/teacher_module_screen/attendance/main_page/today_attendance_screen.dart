import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../../provider/attendance/teacher_scan_provider.dart';
import '../../../../widgets/custom_widgets/text/title_text.dart';
import 'student_card.dart';

class TodayAttendanceScreen extends StatefulWidget {
  const TodayAttendanceScreen({super.key, this.isClassIn = true});
  final bool isClassIn;

  @override
  State<TodayAttendanceScreen> createState() => _TodayAttendanceScreenState();
}

class _TodayAttendanceScreenState extends State<TodayAttendanceScreen> {
  late String currentDate;
  @override
  void initState() {
    super.initState();
    getCurrentDate();
  }

  getCurrentDate() {
    DateTime now = DateTime.now();
    String formattedDate = DateFormat('dd/MM/yy').format(now);
    currentDate = formattedDate.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          toolbarHeight: 60,
          title: Text("Attendance - $currentDate"),
          elevation: 0.5,
        ),
        body: FutureBuilder(
            future: Provider.of<TeacherScanProvider>(context, listen: false)
                .getCompletedStudentDetails(),
            builder: (context, dataSnapshot) {
              if (dataSnapshot.connectionState == ConnectionState.waiting) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              } else {
                if (dataSnapshot.error != null) {
                  return const Center(
                    child: Text('An error occured'),
                  );
                } else {
                  return Consumer<TeacherScanProvider>(
                    builder: (context, pro, child) => Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ListView.builder(
                        itemCount: pro.completeAttendanceModel!.records.length,
                        itemBuilder: (context, i) => Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            i == 0
                                ? TitleTextWidget(
                                    title:
                                        "Total-${pro.completeAttendanceModel!.records.length}")
                                : const SizedBox.shrink(),
                            StudentCard(
                              isImage: pro
                                  .completeAttendanceModel!.records[i].isImage,
                              studentImage: pro.completeAttendanceModel!
                                  .records[i].imageFilename,
                              studentName: pro.completeAttendanceModel!
                                  .records[i].studentName,
                              isAbsent: pro.completeAttendanceModel!.records[i]
                                          .classAttendance ==
                                      "present"
                                  ? false
                                  : pro.completeAttendanceModel!.records[i]
                                              .classAttendance ==
                                          null
                                      ? true
                                      : true,
                              isNav: false,
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }
              }
            }));
  }
}
