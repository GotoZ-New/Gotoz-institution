import 'package:flutter/material.dart';

import '../../../../../helper/utils/size_config.dart';
import '../../../../../widgets/custom_widgets/box/horizontal_box.dart';
import '../../../../../widgets/custom_widgets/box/vertical_box.dart';

class StudentAbsent extends StatelessWidget {
  const StudentAbsent({
    Key? key,
    required this.studentImage,
    required this.studentName,
  }) : super(key: key);
  final String studentImage;
  final String studentName;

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
                  ),
                  const VerticalBox(height: 20),
                  Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: const Color.fromRGBO(182, 73, 73, 1),
                        radius: getProportionateScreenHeight(5),
                      ),
                      const HorizontalBox(width: 8),
                      const Text("Absent"),
                    ],
                  )
                ],
              ),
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
