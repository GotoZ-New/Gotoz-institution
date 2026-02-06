import 'package:flutter/material.dart';

import '../helper/utils/size_config.dart';
import 'colors.dart';

TextStyle subTitleStyle() => TextStyle(
    fontWeight: FontWeight.w500,
    color: CustomColor.subTitle,
    fontSize: getProportionateScreenWidth(14));
TextStyle headingTextStyle() => TextStyle(
    fontWeight: FontWeight.w600, fontSize: getProportionateScreenWidth(36));
TextStyle hintTextStyle() => TextStyle(
    fontWeight: FontWeight.w400,
    fontSize: getProportionateScreenHeight(18),
    color: const Color.fromRGBO(5, 31, 50, 0.6));

TextStyle pinStyle = TextStyle(
    fontSize: getProportionateScreenWidth(24), fontWeight: FontWeight.bold);
