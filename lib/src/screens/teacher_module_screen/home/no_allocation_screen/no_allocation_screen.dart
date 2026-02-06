import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../helper/utils/image_url_generate.dart';
import '../../../../helper/utils/size_config.dart';
import '../../../../provider/teacher_provider/teacher_main_provider.dart';
import '../../../../widgets/custom_widgets/box/vertical_box.dart';
import '../../../../widgets/custom_widgets/button/custom_button.dart';
import '../../../../widgets/custom_widgets/text/sub_title_text.dart';

class NoAllocationScreen extends StatelessWidget {
  const NoAllocationScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SizedBox(
          width: SizeConfig.screenWidth,
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.center, children: [
            VerticalBox(height: getProportionateScreenHeight(139)),
            Image.asset(
              generateIconsUrl('no_allocation.png'),
              height: getProportionateScreenHeight(209),
              width: getProportionateScreenWidth(230),
              fit: BoxFit.contain,
            ),
            VerticalBox(height: getProportionateScreenHeight(50)),
            const SubTitleWidget(
              label:
                  "You are not assigned for any class.\nPlease contact your admin",
              textAlign: TextAlign.center,
            ),
            VerticalBox(height: getProportionateScreenHeight(24)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: CustomButton(
                  borderRadius: 10,
                  onTap: () async {
                    await context.read<TeacherMainProvider>().getProfile();
                  },
                  label: "Refresh",
                  isEnabled: true,
                  verticalPadding: 8,
                  width: getProportionateScreenWidth(109)),
            ),
            VerticalBox(height: getProportionateScreenHeight(4)),
          ]),
        ),
      ),
    );
  }
}
