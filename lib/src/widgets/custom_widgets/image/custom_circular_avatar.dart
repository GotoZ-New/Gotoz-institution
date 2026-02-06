import 'package:flutter/material.dart';

import '../../../constants/api_url.dart';
import '../../../helper/utils/size_config.dart';

class CustomCircularAvatar extends StatelessWidget {
  const CustomCircularAvatar(
      {Key? key, required this.profilePhoto, required this.isImage})
      : super(key: key);
  final String profilePhoto;
  final bool isImage;

  @override
  Widget build(BuildContext context) {
    return Center(
        child: isImage
            ? CircleAvatar(
                backgroundColor: Colors.transparent,
                radius: getProportionateScreenHeight(60),
                backgroundImage:
                    NetworkImage(APIUrl.imageBaseUrl + profilePhoto),
              )
            : CircleAvatar(
                backgroundColor: Colors.transparent,
                radius: getProportionateScreenHeight(60),
                backgroundImage: AssetImage(profilePhoto),
              ));
  }
}
