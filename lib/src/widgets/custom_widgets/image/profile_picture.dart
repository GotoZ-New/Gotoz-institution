import 'package:flutter/material.dart';

class ProfilePictureWidget extends StatelessWidget {
  const ProfilePictureWidget(
      {Key? key, this.radius = 20.0, required this.image})
      : super(key: key);
  final double radius;
  final ImageProvider image;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: radius,
      backgroundColor: const Color.fromRGBO(196, 196, 196, 1),
      backgroundImage: image,
    );
  }
}

// class NetworkProfilePictureWidget extends StatelessWidget {
//   const NetworkProfilePictureWidget(
//       {Key? key, this.radius = 20.0, required this.image})
//       : super(key: key);
//   final double radius;
//   final Widget image;

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: radius,
//       width: radius,
//       decoration: const ShapeDecoration(
//         shape: CircleBorder(),
//       ),
//       child: image,
//     );
//   }
// }
