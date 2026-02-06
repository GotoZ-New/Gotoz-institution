import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../helper/utils/date_time_format.dart';
import '../../../../../provider/teacher_provider/teacher_main_provider.dart';
import '../../../../../widgets/custom_widgets/text/title_text.dart';
import '../../../../common_screen/no_records.dart';
import '../student_card.dart';
import '../student_details.dart';
import 'total_student_attendance_screen.dart';

class PresentStudentAttendance extends StatefulWidget {
  const PresentStudentAttendance({
    Key? key,
    required this.dateId,
  }) : super(key: key);
  final int dateId;
  @override
  State<PresentStudentAttendance> createState() =>
      _PresentStudentAttendanceState();
}

class _PresentStudentAttendanceState extends State<PresentStudentAttendance> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {});
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
        future: Provider.of<TeacherMainProvider>(context, listen: false)
            .getSpecificDateStudentHistory(widget.dateId),
        builder: (context, dataSnapshot) {
          if (dataSnapshot.connectionState == ConnectionState.waiting) {
            return attendanceAllShimmerView(context);
          } else {
            if (dataSnapshot.error != null) {
              return const Center(
                child: Text('An error occured'),
              );
            } else {
              return Consumer<TeacherMainProvider>(
                builder: (context, pro, child) => Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: pro.studentAttendanceDetailModel!.records[0]
                          .numberOfPresent.isEmpty
                      ? const NoRecordScreen()
                      : ListView.builder(
                          itemCount: pro.studentAttendanceDetailModel!
                              .records[0].numberOfPresent.length,
                          itemBuilder: (context, i) => Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              i == 0
                                  ? TitleTextWidget(
                                      title:
                                          "Total-${(pro.studentAttendanceDetailModel!.records[0].numberOfPresent.length).toString()}")
                                  : const SizedBox.shrink(),
                              InkWell(
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => StudentDetails(
                                                institutionId: pro
                                                    .attendanceHistoryModel!
                                                    .records[0]
                                                    .institutionId
                                                    .toString(),
                                                numberOfSent: pro
                                                    .studentAttendanceDetailModel!
                                                    .records[0]
                                                    .numberOfPresent[i],
                                                date: dateTimeFormat(
                                                    pro.studentAttendanceDetailModel!
                                                        .records[0].updatedAt
                                                        .toString(),
                                                    "yyyy-MM-dd"),
                                                attendanceDate: dateTimeFormat(
                                                    pro.studentAttendanceDetailModel!
                                                        .records[0].updatedAt
                                                        .toString(),
                                                    "dd-MMM-yyyy"),
                                              )));
                                },
                                child: StudentCard(
                                  isImage: true,
                                  studentImage: pro
                                      .studentAttendanceDetailModel!
                                      .records[0]
                                      .numberOfPresent[i]
                                      .imageFilename,
                                  studentName: pro
                                      .studentAttendanceDetailModel!
                                      .records[0]
                                      .numberOfPresent[i]
                                      .studentName,
                                  isAbsent: false,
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
