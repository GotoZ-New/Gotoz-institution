import 'package:flutter/material.dart';

import '../../../helper/utils/size_config.dart';

class TextButtonWidget extends StatelessWidget {
  const TextButtonWidget(
      {Key? key, required this.child, this.radius = 0.0, this.isShadow = false})
      : super(key: key);
  final Widget child;
  final double radius;
  final bool isShadow;
  @override
  Widget build(BuildContext context) {
    return Container(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(radius),
            color: Colors.white,
            boxShadow: isShadow
                ? const [
                    BoxShadow(
                      color: Color.fromRGBO(0, 0, 0, 0.06),
                      blurRadius: 30,
                      offset: Offset(0, 4),
                    )
                  ]
                : []),
        width: SizeConfig.screenWidth,
        margin:
            EdgeInsets.symmetric(vertical: getProportionateScreenHeight(16)),
        // height: getProportionateScreenHeight(65),
        alignment: Alignment.center,
        child: child);
  }
}
