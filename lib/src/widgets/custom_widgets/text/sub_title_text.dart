import 'package:flutter/material.dart';

import '../../../constants/text_style.dart';
import '../../../helper/utils/size_config.dart';

class SubTitleWidget extends StatelessWidget {
  const SubTitleWidget(
      {Key? key,
      required this.label,
      this.fontSize = 16,
      this.textAlign = TextAlign.left})
      : super(key: key);
  final String label;
  final double fontSize;
  final TextAlign textAlign;
  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      textAlign: textAlign,
      style: subTitleStyle().copyWith(
        fontSize: getProportionateScreenWidth(fontSize),
      ),
    );
  }
}
