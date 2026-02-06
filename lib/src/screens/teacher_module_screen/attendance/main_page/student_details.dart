import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../api/model/student_attendance_detail_model.dart';
import '../../../../constants/api_url.dart';
import '../../../../constants/colors.dart';
import '../../../../constants/text_style.dart';
import '../../../../helper/utils/date_time_format.dart';
import '../../../../provider/attendance/teacher_scan_provider.dart';
import '../../../../widgets/custom_widgets/box/horizontal_box.dart';
import '../../../../widgets/custom_widgets/box/vertical_box.dart';
import '../../../common_screen/no_records.dart';
import 'custome_in_out_details.dart';

class StudentDetails extends StatelessWidget {
  const StudentDetails(
      {Key? key,
      required this.numberOfSent,
      required this.date,
      this.isLive = false,
      required this.institutionId,
      required this.attendanceDate})
      : super(key: key);
  final NumberOfSent numberOfSent;
  final String date;
  final String attendanceDate;
  final String institutionId;
  final bool isLive;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        bottom: PreferredSize(
            child: Container(
              color: const Color.fromARGB(15, 225, 226, 226),
              height: 6.0,
            ),
            preferredSize: const Size.fromHeight(4.0)),
        elevation: 0.18,
        backgroundColor: Colors.white,
        leading: InkWell(
            onTap: () {
              Navigator.pop(context);
            },
            child: Icon(
              Icons.arrow_back,
              color: CustomColor.buttonBackground,
            )),
        title: Text(
          "Attendance - $attendanceDate",
          style: TextStyle(
            color: CustomColor.buttonBackground,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.only(right: 16, left: 16),
        child: Column(
          children: [
            const VerticalBox(height: 12),
            FutureBuilder(
                future: context
                    .read<TeacherScanProvider>()
                    .getSpecificStudentHistory(
                        date, numberOfSent.id.toString()),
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
                          builder: (context, pro, _) {
                        return pro.specificStudentDataModel == null
                            ? const SizedBox.shrink()
                            : pro.specificStudentDataModel!.success == false
                                ? const Center(child: NoRecordScreen())
                                : Column(
                                    children: [
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              child: SizedBox.fromSize(
                                                  size:
                                                      const Size.fromRadius(30),
                                                  child: numberOfSent
                                                              .imageFilename ==
                                                          null
                                                      ? Image.asset(
                                                          "assets/icons/default_image.png")
                                                      : Image.network(
                                                          APIUrl.imageBaseUrl +
                                                              numberOfSent
                                                                  .imageFilename!,
                                                          fit: BoxFit.cover,
                                                        ))),
                                          const HorizontalBox(width: 10),
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              const VerticalBox(height: 5),
                                              Text(
                                                numberOfSent.studentName,
                                              ),
                                              const VerticalBox(height: 20),
                                              const HorizontalBox(width: 8),
                                              Text(
                                                pro.specificStudentDataModel!
                                                    .records[0].studentId,
                                                style: subTitleStyle(),
                                              )
                                            ],
                                          ),
                                        ],
                                      ),
                                      const VerticalBox(height: 20),
                                      CustomInOutDetails(
                                          inTime:
                                              "Bus In - ${pro.specificStudentDataModel!.records[0].studentHistory.onboarded == null ? "" : dateTimeFormat(pro.specificStudentDataModel!.records[0].studentHistory.onboarded.toString(), "hh:mm aa")}",
                                          outTime:
                                              "Bus Out - ${pro.specificStudentDataModel!.records[0].studentHistory.reachedAtSchool == null ? "" : dateTimeFormat(pro.specificStudentDataModel!.records[0].studentHistory.reachedAtSchool.toString(), "hh:mm aa")}"),
                                      const VerticalBox(height: 25),
                                      CustomInOutDetails(
                                          inTime:
                                              "Class In - ${pro.specificStudentDataModel!.records[0].studentHistory.classIn == null ? "" : dateTimeFormat(pro.specificStudentDataModel!.records[0].studentHistory.classIn.toString(), "hh:mm aa")}",
                                          outTime:
                                              "Class Out -${pro.specificStudentDataModel!.records[0].studentHistory.classOut == null ? "" : dateTimeFormat(pro.specificStudentDataModel!.records[0].studentHistory.classOut.toString(), "hh:mm aa")}"),
                                      const VerticalBox(height: 25),
                                      CustomInOutDetails(
                                          inTime:
                                              "Bus In - ${pro.specificStudentDataModel!.records[0].studentHistory.departFromSchool == null ? "" : dateTimeFormat(pro.specificStudentDataModel!.records[0].studentHistory.departFromSchool.toString(), "hh:mm aa")}",
                                          outTime:
                                              "Bus Out - ${pro.specificStudentDataModel!.records[0].studentHistory.atHome == null ? "" : dateTimeFormat(pro.specificStudentDataModel!.records[0].studentHistory.atHome.toString(), "hh:mm aa")}"),
                                    ],
                                  );
                      });
                    }
                  }
                })
          ],
        ),
      ),
    );
  }
}
