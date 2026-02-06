import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../helper/utils/size_config.dart';
import '../../../../../provider/teacher_provider/teacher_main_provider.dart';
import '../../../../../widgets/custom_widgets/box/horizontal_box.dart';
import '../../../../../widgets/custom_widgets/box/vertical_box.dart';
import '../../../../../widgets/custom_widgets/shimmer/shimmer.dart';
import '../../../../../widgets/custom_widgets/text/title_text.dart';
import '../../../../common_screen/no_records.dart';
import '../student_card.dart';

class AbsentStudentAttendance extends StatefulWidget {
  const AbsentStudentAttendance({Key? key, required this.dateId})
      : super(key: key);
  final int dateId;
  @override
  State<AbsentStudentAttendance> createState() =>
      _AbsentStudentAttendanceState();
}

class _AbsentStudentAttendanceState extends State<AbsentStudentAttendance> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
        future: Provider.of<TeacherMainProvider>(context, listen: false)
            .getSpecificDateStudentHistory(widget.dateId),
        builder: (context, dataSnapshot) {
          if (dataSnapshot.connectionState == ConnectionState.waiting) {
            return absentShimmerView(context);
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
                          .numberOfAbsent.isEmpty
                      ? const NoRecordScreen()
                      : ListView.builder(
                          itemCount: pro.studentAttendanceDetailModel!
                              .records[0].numberOfAbsent.length,
                          itemBuilder: (context, i) => Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              i == 0
                                  ? TitleTextWidget(
                                      title:
                                          "Total-${(pro.studentAttendanceDetailModel!.records[0].numberOfAbsent.length).toString()}")
                                  : const SizedBox.shrink(),
                              StudentCard(
                                isImage: true,
                                studentImage: pro.studentAttendanceDetailModel!
                                    .records[0].numberOfAbsent[i].imageFilename,
                                studentName: pro.studentAttendanceDetailModel!
                                    .records[0].numberOfAbsent[i].studentName,
                                isAbsent: true,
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

Shimmer absentShimmerView(BuildContext context) {
  SizeConfig().init(context);

  return Shimmer.fromColors(
      child: ListView.builder(
        itemCount: 10,
        physics: const BouncingScrollPhysics(),
        shrinkWrap: true,
        scrollDirection: Axis.vertical,
        itemBuilder: (BuildContext context, int index) {
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: getProportionateScreenHeight(50),
                  width: getProportionateScreenWidth(50),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.white),
                ),
                const HorizontalBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const VerticalBox(height: 10),
                    Container(
                      height: getProportionateScreenHeight(10),
                      width: getProportionateScreenWidth(41),
                      color: Colors.white,
                    ),
                    const VerticalBox(height: 12),
                    Container(
                      height: getProportionateScreenHeight(10),
                      width: getProportionateScreenWidth(50),
                      color: Colors.white,
                    )
                  ],
                )
              ],
            ),
          );
        },
      ),
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!);
}
