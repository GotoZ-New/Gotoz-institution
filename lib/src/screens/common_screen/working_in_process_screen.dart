import 'package:flutter/material.dart';

import '../../constants/colors.dart';
import '../../widgets/custom_widgets/text/title_text.dart';

class WorkInProcessScreen extends StatelessWidget {
  const WorkInProcessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustomColor.yellowColor,
      appBar: AppBar(
          backgroundColor: CustomColor.yellowColor,
          leading: IconButton(
              onPressed: () => Navigator.of(context).pop(),
              icon: const Icon(Icons.arrow_back_rounded))),
      body: const Center(
        child: TitleTextWidget(title: "Work in Process"),
      ),
    );
  }
}
