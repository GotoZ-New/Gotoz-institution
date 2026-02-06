import 'package:flutter/material.dart';

import '../../../constants/text_style.dart';
import '../box/horizontal_box.dart';

class StatusIcon extends StatelessWidget {
  const StatusIcon({
    Key? key,
    required this.bgIconColor,
    required this.iconData,
    required this.statusString,
    required this.textColor,
  }) : super(key: key);
  final Color bgIconColor;
  final Color textColor;
  final IconData iconData;
  final String statusString;

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Container(
          decoration: BoxDecoration(color: bgIconColor, shape: BoxShape.circle),
          child: Padding(
            padding: const EdgeInsets.all(3.0),
            child: Icon(
              iconData,
              color: Colors.white,
              size: 16,
            ),
          )),
      const HorizontalBox(width: 8),
      Text(
        statusString,
        style: subTitleStyle().copyWith(
          color: textColor,
          fontSize: 16,
        ),
      )
    ]);
  }
}
