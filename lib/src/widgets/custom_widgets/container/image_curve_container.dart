import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../constants/api_url.dart';

class ImageCurveContainer extends StatelessWidget {
  const ImageCurveContainer({
    Key? key,
    required this.borderRadius,
    required this.imageRadius,
    required this.imageUrl,
  }) : super(key: key);
  final double borderRadius;
  final double imageRadius;
  final String imageUrl;
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: SizedBox.fromSize(
        size: Size.fromRadius(imageRadius),
        child: Image.asset(imageUrl, fit: BoxFit.cover),
      ),
    );
  }
}

class NetworkImageCurveContainer extends StatelessWidget {
  const NetworkImageCurveContainer({
    Key? key,
    required this.borderRadius,
    required this.imageRadius,
    required this.imageUrl,
  }) : super(key: key);
  final double borderRadius;
  final double imageRadius;
  final String imageUrl;
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: SizedBox.fromSize(
        size: Size.fromRadius(imageRadius),
        child: CachedNetworkImage(
          imageUrl: APIUrl.imageBaseUrl + imageUrl,
          imageBuilder: (context, imageProvider) => Container(
            height: imageRadius,
            width: imageRadius,
            decoration: BoxDecoration(
              // shape: BoxShape.circle,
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
          errorWidget: (context, url, error) => SizedBox(
              height: 42,
              width: 42,
              child: Image.asset("assets/icons/default_image.png")),
        ),
      ),
    );
  }
}
