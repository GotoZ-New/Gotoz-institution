import 'package:flutter/material.dart';

import '../../helper/utils/size_config.dart';

class NoRecordScreen extends StatelessWidget {
  const NoRecordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return Container(
      color: Colors.white,
      child: Center(
        child: Image.asset(
          "assets/images/empty_space_image/no_records.png",
          width: getProportionateScreenWidth(240),
        ),
      ),
    );
  }
}
