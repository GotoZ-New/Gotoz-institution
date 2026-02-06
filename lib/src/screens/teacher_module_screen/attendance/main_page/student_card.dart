import 'package:flutter/material.dart';

import '../../../../constants/api_url.dart';
import '../../../../constants/colors.dart';
import '../../../../helper/utils/size_config.dart';
import '../../../../widgets/custom_widgets/box/horizontal_box.dart';
import '../../../../widgets/custom_widgets/box/vertical_box.dart';

class StudentCard extends StatelessWidget {
  const StudentCard(
      {Key? key,
      this.studentImage = "",
      required this.studentName,
      required this.isAbsent,
      required this.isImage,
      this.isAttendance = true,
      this.isNav = true})
      : super(key: key);
  final String? studentImage;
  final String studentName;
  final bool isAbsent;
  final bool isNav;
  final bool isImage;
  final bool isAttendance;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: SizedBox.fromSize(
                          size: const Size.fromRadius(30),
                          child: isImage && studentImage != null
                              ? Image.network(
                                  APIUrl.imageBaseUrl + studentImage!,
                                  fit: BoxFit.cover,
                                )
                              : Image.asset(
                                  "assets/icons/default_image.png",
                                  fit: BoxFit.cover,
                                ))),
                  const HorizontalBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      VerticalBox(height: !isAttendance ? 20 : 5),
                      Text(
                        studentName,
                      ),
                      const VerticalBox(height: 20),
                      !isAttendance
                          ? const SizedBox.shrink()
                          : isAbsent
                              ? Row(
                                  children: [
                                    CircleAvatar(
                                      backgroundColor:
                                          const Color.fromRGBO(182, 73, 73, 1),
                                      radius: getProportionateScreenHeight(5),
                                    ),
                                    const HorizontalBox(width: 8),
                                    const Text("Absent"),
                                  ],
                                )
                              : Row(
                                  children: [
                                    CircleAvatar(
                                      backgroundColor:
                                          const Color.fromRGBO(94, 173, 57, 1),
                                      radius: getProportionateScreenHeight(5),
                                    ),
                                    const HorizontalBox(width: 8),
                                    const Text("Present"),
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
          isAbsent
              ? const SizedBox.shrink()
              : isNav
                  ? Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 18,
                      color: CustomColor.buttonBackground,
                    )
                  : const SizedBox.shrink()
        ],
      ),
    );
  }
}
