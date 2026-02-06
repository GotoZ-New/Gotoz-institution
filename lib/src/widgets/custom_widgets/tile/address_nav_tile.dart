import 'package:flutter/material.dart';

import '../../../constants/colors.dart';
import '../../../constants/text_style.dart';
import '../../../helper/utils/size_config.dart';

class AddressListTileNavButton extends StatelessWidget {
  const AddressListTileNavButton({
    Key? key,
    required this.title,
  }) : super(key: key);
  final String title;
  @override
  Widget build(BuildContext context) {
    return IntrinsicWidth(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            title,
            style: headingTextStyle().copyWith(
                fontSize: getProportionateScreenWidth(16),
                color: CustomColor.yellowColor),
          ),
          Container(
            height: 2,
            color: CustomColor.yellowColor,
          )
        ],
      ),
    );
  }
}


