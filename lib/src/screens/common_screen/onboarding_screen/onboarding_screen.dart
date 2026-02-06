import 'package:flutter/material.dart';
import 'package:locus_school/l10n/app_localizations.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:locus_school/src/screens/common_screen/no_internet_screen.dart';
import 'package:provider/provider.dart';

import '../../../constants/app_text.dart';
import '../../../constants/text_style.dart';
import '../../../helper/utils/size_config.dart';
import '../../../widgets/custom_widgets/container/employee_category_container.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);

    return SafeArea(
      child: Provider.of<InternetConnectionStatus>(context) ==
              InternetConnectionStatus.disconnected
          ? const NoInternetScreen()
          : Scaffold(
              body: Padding(
                padding: const EdgeInsets.all(16.0),
                child: SingleChildScrollView(
                  child: SizedBox(
                    height: SizeConfig.screenHeight - 80,
                    width: SizeConfig.screenWidth,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: getProportionateScreenHeight(134),
                        ),
                        Text(
                          AppLocalizations.of(context)!
                              .who_using_the_app
                              .toString(),
                          style: headingTextStyle().copyWith(
                              fontSize: getProportionateScreenWidth(34)),
                        ),
                        SizedBox(
                          height: getProportionateScreenHeight(50),
                        ),
                        Expanded(
                            child: NannyCategoryContainer(
                          label: AppLocalizations.of(context)!.nanny.toString(),
                          category: AppText.nanny,
                        )),
                        SizedBox(
                          height: getProportionateScreenHeight(16),
                        ),
                        Expanded(
                            child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Expanded(
                                child: EmployeeCategoryContainer(
                              imageUrl: "assets/images/teacher_image.png",
                              category: AppText.teacher,
                              label: AppLocalizations.of(context)!
                                  .teacher
                                  .toString(),
                            )),
                            SizedBox(
                              width: getProportionateScreenWidth(8),
                            ),
                            Expanded(
                                child: EmployeeCategoryContainer(
                              imageUrl: "assets/images/security_image.png",
                              category: AppText.gateKeeper,
                              label: AppLocalizations.of(context)!
                                  .security
                                  .toString(),
                            )),
                          ],
                        )),
                        const Spacer(),
                      ],
                    ),
                  ),
                ),
              ),
            ),
    );
  }
}
