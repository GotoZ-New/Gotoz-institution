import 'dart:ui';

import 'package:flutter/material.dart';
import '../../../helper/utils/size_config.dart';
import '../box/vertical_box.dart';
import '../text/sub_title_text.dart';
import '../text/title_text.dart';

class CustomDialogBox extends StatelessWidget {
  const CustomDialogBox({
    Key? key,
    required this.title,
    required this.subTitle,
    required this.child,
  }) : super(key: key);
  final String title;
  final String subTitle;
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 1, sigmaY: 1),
      child: Dialog(
        insetPadding:
            EdgeInsets.symmetric(horizontal: getProportionateScreenWidth(16)),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        elevation: 0,
        child: contentBox(context),
      ),
    );
  }

  contentBox(context) {
    return Container(
      padding: const EdgeInsets.all(8),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        const VerticalBox(height: 24),
        TitleTextWidget(
          title: title,
          fontWeight: FontWeight.w600,
          fontSize: 20,
        ),
        const VerticalBox(height: 24),
        SubTitleWidget(label: subTitle),
        const VerticalBox(height: 40),
        child,
        const VerticalBox(height: 24),
      ]),
    );
  }
}
