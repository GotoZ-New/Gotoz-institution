import 'package:flutter/material.dart';

import '../../../constants/text_style.dart';
import '../../../helper/utils/size_config.dart';

class TitleTextWidget extends StatelessWidget {
  const TitleTextWidget(
      {Key? key,
      this.textAlign = TextAlign.left,
      required this.title,
      this.fontSize = 18,
      this.fontWeight = FontWeight.w500,
      this.textColor = const Color.fromRGBO(5, 31, 50, 1)})
      : super(key: key);
  final String title;
  final double fontSize;
  final FontWeight fontWeight;
  final Color textColor;
  final TextAlign textAlign;
  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      textAlign: textAlign,
      style: headingTextStyle().copyWith(
          fontWeight: fontWeight,
          color: textColor,
          fontSize: getProportionateScreenWidth(fontSize)),
    );
  }
}
