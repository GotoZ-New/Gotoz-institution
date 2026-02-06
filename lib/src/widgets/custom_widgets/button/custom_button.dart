import 'package:flutter/material.dart';

import '../../../constants/colors.dart';
import '../../../constants/text_style.dart';
import '../../../helper/utils/size_config.dart';

class CustomButton extends StatelessWidget {
  const CustomButton(
      {Key? key,
      this.borderColor = Colors.black,
      this.backgroundColor = const Color.fromRGBO(5, 31, 50, 1),
      required this.onTap,
      required this.label,
      required this.isEnabled,
      required this.verticalPadding,
      this.borderRadius = 16,
      this.textSize = 15,
      required this.width,
      this.textColor = Colors.white,
      this.horizontalPadding = 0.0,
      this.alignment = TextAlign.start})
      : super(key: key);
  final Function onTap;
  final String label;
  final TextAlign alignment;
  final bool isEnabled;
  final double verticalPadding;
  final double horizontalPadding;
  final double borderRadius;
  final double textSize;
  final double width;
  final Color backgroundColor;
  final Color textColor;
  final Color borderColor;
  @override
  Widget build(BuildContext context) {
    return Material(
      
      clipBehavior: Clip.antiAlias,
      borderRadius: BorderRadius.circular(borderRadius),
      type: MaterialType.transparency,
      elevation: 6.0,
      color: Colors.red,
      shadowColor: Colors.grey[50],
      child: Ink(
        width: width,
        decoration: BoxDecoration(
            color: isEnabled ? backgroundColor : CustomColor.disabledColor,
            borderRadius: BorderRadius.circular(borderRadius),
            border: Border.all(
                color: isEnabled ? borderColor : Colors.transparent)),
        child: InkWell(
          splashColor: Colors.white.withOpacity(0.0),
          onTap: isEnabled
              ? () {
                  onTap();
                }
              : () {},
          child: Padding(
            padding: EdgeInsets.symmetric(
                vertical: getProportionateScreenHeight(verticalPadding),
                horizontal: getProportionateScreenWidth(horizontalPadding)),
            child: Center(
                child: Text(
              label,
              textAlign: alignment,
              style: subTitleStyle().copyWith(
                  color: textColor,
                  fontSize: getProportionateScreenWidth(textSize),
                  letterSpacing: 0.4),
            )),
          ),
        ),
      ),
    );
  }
}
