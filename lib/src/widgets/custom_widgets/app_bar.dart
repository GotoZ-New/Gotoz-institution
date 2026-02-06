import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../constants/api_url.dart';
import '../../constants/text_style.dart';
import '../../helper/utils/size_config.dart';
import 'image/profile_picture.dart';

AppBar appBarWithLeading(title, context, elevation) {
  return AppBar(
    leading: InkWell(
        onTap: () {
          Navigator.pop(context);
        },
        child: const Icon(Icons.arrow_back_rounded)),
    titleSpacing: 0.0,
    elevation: elevation,
    title: Text(
      title,
      style: headingTextStyle().copyWith(
          fontSize: getProportionateScreenWidth(22), letterSpacing: 0.6),
    ),
  );
}

AppBar appbarWithAction(
    BuildContext context, String imageUrl, Widget appBarActionWidget,
    {bool isImage = false, String name = ""}) {
  return AppBar(
    toolbarHeight: 80,
    leading: Padding(
      padding: const EdgeInsets.only(
        top: 16.0,
        left: 16.0,
        bottom: 16,
      ),
      child: isImage
          ? CachedNetworkImage(
              imageUrl: APIUrl.imageBaseUrl + imageUrl,
              imageBuilder: (context, imageProvider) => Container(
                height: 42,
                width: 42,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  image: DecorationImage(
                    image: imageProvider,
                    fit: BoxFit.fill,
                  ),
                ),
              ),
              placeholder: (context, url) => const SizedBox(
                  height: 42,
                  width: 42,
                  child: CircularProgressIndicator(
                    color: Colors.grey,
                  )),
              errorWidget: (context, url, error) => const Icon(Icons.error),
            )
          : const ProfilePictureWidget(
              image: AssetImage(
              "assets/images/profile/profile.png",
            )),
    ),
    title: Row(
      children: [
        Text(
          "Welcome",
          style: TextStyle(fontSize: getProportionateScreenHeight(20)),
        ),
        Expanded(
          child: Text(
            "  ",
            style: subTitleStyle(),
            maxLines: 1,
          ),
        )
      ],
    ),
    actions: [appBarActionWidget],
  );
}

AppBar appBarWithLeading2(title, context, {fontSize = 22.0}) {
  return AppBar(
    leading: InkWell(
        onTap: () {
          Navigator.pop(context);
        },
        child: const Icon(Icons.arrow_back_rounded)),
    titleSpacing: 0.0,
    elevation: 0.5,
    toolbarHeight: 70,
    title: Text(
      title,
      style: headingTextStyle().copyWith(
          fontSize: getProportionateScreenWidth(fontSize), letterSpacing: 0.6),
    ),
  );
}
