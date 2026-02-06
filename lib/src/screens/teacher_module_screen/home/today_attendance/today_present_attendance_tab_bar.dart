import 'package:flutter/material.dart';
import 'package:locus_school/src/screens/common_screen/no_records.dart';
import 'package:provider/provider.dart';

import '../../../../helper/utils/date_time_format.dart';
import '../../../../helper/utils/navigation.dart';
import '../../../../provider/attendance/teacher_scan_provider.dart';
import '../../../../provider/teacher_provider/teacher_main_provider.dart';
import '../../../../widgets/custom_widgets/loaders/loader.dart';
import '../../../../widgets/custom_widgets/text/title_text.dart';
import '../../attendance/main_page/student_card.dart';
import 'student_live_attendance.dart';

class TodayAttendancePresentTabBar extends StatelessWidget {
  const TodayAttendancePresentTabBar({super.key});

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
                builder: (context, pro, child) => context
                        .read<TeacherMainProvider>()
                        .presentStudentIdList
                        .isEmpty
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
                                              "Total-${context.read<TeacherMainProvider>().presentStudentIdList.length.toString()}"),
                                    )
                                  : const SizedBox.shrink(),
                              context
                                      .read<TeacherMainProvider>()
                                      .presentStudentIdList
                                      .contains(pro.completeAttendanceModel!
                                          .records[i].id)
                                  ? InkWell(
                                      onTap: () {
                                        navigationToScreen(
                                            context,
                                            LiveAttendanceStudent(
                                                isLive: true,
                                                date: getCurrentDate(
                                                    "yyyy-MM-dd"),
                                                institutionId: pro
                                                    .completeAttendanceModel!
                                                    .records[i]
                                                    .institutionId,
                                                studentId: pro
                                                    .completeAttendanceModel!
                                                    .records[i]
                                                    .id
                                                    .toString(),
                                                record: pro
                                                    .completeAttendanceModel!
                                                    .records[i]));
                                      },
                                      child: StudentCard(
                                        isImage: pro.completeAttendanceModel!
                                            .records[i].isImage,
                                        studentImage: pro
                                            .completeAttendanceModel!
                                            .records[i]
                                            .imageFilename,
                                        studentName: pro
                                            .completeAttendanceModel!
                                            .records[i]
                                            .studentName,
                                        isAbsent: pro
                                                    .completeAttendanceModel!
                                                    .records[i]
                                                    .classAttendance ==
                                                "present"
                                            ? false
                                            : pro
                                                        .completeAttendanceModel!
                                                        .records[i]
                                                        .classAttendance ==
                                                    null
                                                ? true
                                                : true,
                                        isNav: true,
                                      ),
                                    )
                                  : const SizedBox.shrink()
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
