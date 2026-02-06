import 'package:flutter/material.dart';
import '../../../../../constants/colors.dart';

import '../../../../../constants/text_style.dart';
import '../../../../../helper/utils/size_config.dart';
import '../../../../../widgets/custom_widgets/box/horizontal_box.dart';
import '../../../../../widgets/custom_widgets/box/vertical_box.dart';

class AllAttendance extends StatelessWidget {
  const AllAttendance(
      {Key? key,
      required this.studentImage,
      required this.studentName,
      required this.studentInTime,
      required this.studentOutTime})
      : super(key: key);
  final String studentImage;
  final String studentName;
  final String studentInTime;
  final String studentOutTime;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: SizedBox.fromSize(
                      size: const Size.fromRadius(30),
                      child: Image.asset(
                        studentImage,
                        fit: BoxFit.cover,
                      ))),
              const HorizontalBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const VerticalBox(height: 5),
                  Text(
                    studentName,
                    style: subTitleStyle().copyWith(
                        color: CustomColor.buttonBackground,
                        fontWeight: FontWeight.w500,
                        fontSize: 14),
                  ),
                  const VerticalBox(height: 20),
                  Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: const Color.fromRGBO(94, 173, 57, 1),
                        radius: getProportionateScreenHeight(5),
                      ),
                      const HorizontalBox(width: 8),
                      Text(
                        studentInTime,
                        style: subTitleStyle(),
                      ),
                      const HorizontalBox(width: 10),
                      CircleAvatar(
                        backgroundColor: const Color.fromRGBO(182, 73, 73, 1),
                        radius: getProportionateScreenHeight(5),
                      ),
                      const HorizontalBox(width: 8),
                      Text(
                        studentOutTime,
                      ),
                    ],
                  )
                ],
              ),
              const Spacer(),
              Column(
                children: const [
                  VerticalBox(height: 15),
                  Icon(
                    Icons.arrow_forward_ios,
                    size: 20,
                  ),
                ],
              )
            ],
          ),
          const VerticalBox(height: 24),
          Divider(
            height: getProportionateScreenHeight(2),
          )
        ],
      ),
    );
  }
}
