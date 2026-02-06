import 'package:flutter/material.dart';

import '../../../constants/colors.dart';
import '../../../constants/text_style.dart';
import '../../../widgets/custom_widgets/box/horizontal_box.dart';
import '../../../widgets/custom_widgets/box/vertical_box.dart';
import '../../../widgets/custom_widgets/text/title_text.dart';

class StopTripInfoTile extends StatelessWidget {
  const StopTripInfoTile({
    Key? key,
    required this.iconData,
    this.isEnable = false,
    this.title = "Pick Up",
    required this.isLast,
    required this.address,
    required this.studentCount,
  }) : super(key: key);
  final IconData iconData;
  final bool isEnable;
  final bool isLast;
  final String title;
  final String address;
  final String studentCount;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 2, 16, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Icon(
                iconData,
                color: isEnable
                    ? CustomColor.buttonBackground
                    : CustomColor.textFieldBorderColor,
              ),
              isLast
                  ? const SizedBox.shrink()
                  : Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Container(
                          width: 1,
                          height: 4.5,
                          color: const Color.fromRGBO(0, 0, 0, 0.2),
                        ),
                        Container(
                          margin: const EdgeInsets.symmetric(vertical: 2),
                          width: 1,
                          height: 5,
                          color: const Color.fromRGBO(0, 0, 0, 0.2),
                        ),
                        Container(
                          margin: const EdgeInsets.symmetric(vertical: 2),
                          width: 1,
                          height: 6.5,
                          color: const Color.fromRGBO(0, 0, 0, 0.2),
                        ),
                        Container(
                          margin: const EdgeInsets.symmetric(vertical: 2),
                          width: 1,
                          height: 5,
                          color: const Color.fromRGBO(0, 0, 0, 0.2),
                        ),
                        Container(
                          margin: const EdgeInsets.symmetric(vertical: 2),
                          width: 1,
                          height: 4,
                          color: const Color.fromRGBO(0, 0, 0, 0.2),
                        ),
                      ],
                    ),
            ],
          ),
          const HorizontalBox(width: 16),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TitleTextWidget(title: title),
                const VerticalBox(height: 6),
                Text(
                  address,
                  style: subTitleStyle(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const VerticalBox(height: 6),
                TitleTextWidget(
                    title: int.parse(studentCount) < 2
                        ? "$studentCount student"
                        : "$studentCount students",
                    fontSize: 16,
                    textColor: const Color.fromRGBO(81, 99, 112, 1)),
              ],
            ),
          )
        ],
      ),
    );
  }
}
