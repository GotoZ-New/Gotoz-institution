import 'package:flutter/material.dart';

import '../../constants/text_style.dart';
import '../../helper/utils/size_config.dart';
import '../../widgets/custom_widgets/box/vertical_box.dart';
import '../../widgets/custom_widgets/button/custom_button.dart';

class NoInternetScreen extends StatelessWidget {
  const NoInternetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              "assets/images/empty_space_image/no_internet.png",
              height: getProportionateScreenHeight(209),
              width: getProportionateScreenWidth(131),
            ),
            const VerticalBox(height: 54),
            Text(
              "No Internet",
              style: subTitleStyle().copyWith(
                fontSize: 16,
                color: const Color.fromRGBO(5, 31, 50, 0.6),
              ),
            ),
            const VerticalBox(height: 6),
            Text(
              "Please check your connection",
              style: subTitleStyle().copyWith(
                fontSize: 16,
                color: const Color.fromRGBO(5, 31, 50, 0.6),
              ),
            ),
            const VerticalBox(height: 24),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: CustomButton(
                  borderRadius: 10,
                  onTap: () async {
                    // await context
                    //     .read<HomeProvider>()
                    //     .getNannyDetails(context: context);
                  },
                  label: "Refresh",
                  isEnabled: true,
                  verticalPadding: 8,
                  width: getProportionateScreenWidth(109)),
            ),
          ],
        ),
      ),
    );
  }
}
