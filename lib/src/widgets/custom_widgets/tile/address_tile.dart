import 'package:flutter/material.dart';

import '../../../constants/text_style.dart';
import '../../../helper/utils/size_config.dart';

class AddressTile extends StatelessWidget {
  const AddressTile({
    Key? key,
    required this.title,
    required this.subWidget,
  }) : super(key: key);
  final String title;
  final Widget subWidget;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 0.0, vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: subTitleStyle().copyWith(
                fontSize: getProportionateScreenWidth(16),
                color: const Color.fromRGBO(5, 31, 50, 0.7)),
          ),
          subWidget
        ],
      ),
    );
  }
}
