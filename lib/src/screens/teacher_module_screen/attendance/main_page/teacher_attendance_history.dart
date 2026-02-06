import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../provider/teacher_provider/teacher_main_provider.dart';
import '../../../common_screen/no_records.dart';
import 'attendance_card.dart';
import 'attendance_shimmer.dart';

class TeacherAttendanceHistoryScreen extends StatelessWidget {
  const TeacherAttendanceHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,
        title: const Text(
          "Attendance",
        ),
      ),
      body: FutureBuilder(
          future: Provider.of<TeacherMainProvider>(context, listen: false)
              .getAttendanceHistory(),
          builder: (context, dataSnapshot) {
            if (dataSnapshot.connectionState == ConnectionState.waiting) {
              return attendanceShimmerView(context);
            } else {
              if (dataSnapshot.error != null) {
                return Center(
                  child: Image.asset("assets/images/empty_space_image/no_records.png"),
                );
              } else {
                return Consumer<TeacherMainProvider>(
                  builder: (context, pro, child) => Padding(
                      padding: const EdgeInsets.all(0.0),
                      child: (pro.attendanceHistoryModel == null ||
                              pro.attendanceHistoryModel!.records.isEmpty)
                          ? const NoRecordScreen()
                          : ListView.builder(
                              itemCount:
                                  pro.attendanceHistoryModel!.records.length,
                              itemBuilder: (context, i) => AttendanceCard(
                                    attendance: pro.attendanceHistoryModel,
                                    index: i,
                                  ))),
                );
              }
            }
          }),
    );
  }
}
