// import 'package:flutter/material.dart';

// import '../../../constants/colors.dart';
// import '../../../helper/utils/size_config.dart';
// import '../../../widgets/custom_widgets/button/slide_action_button.dart';

// class SliderScreen extends StatelessWidget {
//   const SliderScreen({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     SizeConfig().init(context);
//     return Scaffold(
//       body: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Builder(
//             builder: (context) {
//               final GlobalKey<SlideActionState> _key = GlobalKey();
//               return Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: SlideAction(
//                   sliderRotate: false,
//                   textColor: CustomColor.buttonBackground,
//                   innerColor: Colors.white,
//                   backgroundColor: CustomColor.buttonBackground,
//                   outerColor: const Color.fromRGBO(5, 31, 50, 0.1),
//                   borderRadius: 12,
//                   submittedIcon: const Icon(Icons.check, color: Colors.black),
//                   sliderButtonIcon: const Icon(
//                     Icons.arrow_forward_ios_rounded,
//                     color: Colors.black,
//                   ),
//                   key: _key,
//                   text: "Slide to start trip",
//                   secondaryTextColor: Colors.white,
//                   onSubmit: () {
//                     Future.delayed(const Duration(seconds: 1), () {
//                       _key.currentState!.reset();
//                     });
//                   },
//                   secondaryText: 'On Trip',
//                   buttonHighlightColor: CustomColor.yellowColor,
//                 ),
//               );
//             },
//           ),
//           Builder(
//             builder: (context) {
//               final GlobalKey<SlideActionState> _key = GlobalKey();
//               return Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: SlideAction(
//                   sliderRotate: false,
//                   innerColor: CustomColor.yellowColor,
//                   textColor: Colors.white,
//                   highlightColor: Colors.white,
//                   outerColor: CustomColor.buttonBackground,
//                   secondaryTextColor: CustomColor.buttonBackground,
//                   backgroundColor: CustomColor.greenColor,
//                   borderRadius: 12,
//                   submittedIcon: const Icon(Icons.check, color: Colors.black),
//                   sliderButtonIcon: const Icon(
//                     Icons.arrow_forward_ios_rounded,
//                     color: Colors.black,
//                   ),
//                   key: _key,
//                   text: "Slide to cancel trip",
//                   onSubmit: () {
//                     Future.delayed(const Duration(seconds: 1), () {
//                       _key.currentState!.reset();
//                     });
//                   },
//                   secondaryText: 'Complete Trip',
//                   buttonHighlightColor: Colors.white,
//                 ),
//               );
//             },
//           ),
//         ],
//       ),
//     );
//   }
// }
