import 'package:flutter/material.dart';
import 'package:locus_school/l10n/app_localizations.dart';

import '../../../constants/decoration.dart';
import '../../../constants/text_style.dart';
import '../../../helper/utils/navigation.dart';
import '../../../helper/utils/size_config.dart';
import '../../../provider/auth/select_institution_provider.dart';
import '../../../screens/auth_screen/select_institution/select_instituation.dart';
import '../box/horizontal_box.dart';
import '../box/vertical_box.dart';

class EmployeeCategoryContainer extends StatelessWidget {
  const EmployeeCategoryContainer(
      {Key? key,
      required this.label,
      required this.category,
      required this.imageUrl})
      : super(key: key);
  final String label;
  final String category;
  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        SelectInstitutionProvider().saveCategory(category);
        navigationToScreen(
            context,
            SelectInstitutionScreen(
              label: label,
            ));
      },
      child: Container(
        // alignment: Alignment.center,
        // height: getProportionateScreenHeight(176),
        decoration: boxShadow,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(
              imageUrl,
              height: getProportionateScreenHeight(60),
              width: getProportionateScreenWidth(60),
            ),
            const VerticalBox(height: 6),
            Text(
              AppLocalizations.of(context)!.i_am_a.toString(),
              style: subTitleStyle()
                  .copyWith(fontSize: getProportionateScreenWidth(14)),
            ),
            Text(
              label,
              style: subTitleStyle()
                  .copyWith(fontSize: getProportionateScreenWidth(20)),
            ),
          ],
        ),
      ),
    );
  }
}

class NannyCategoryContainer extends StatelessWidget {
  const NannyCategoryContainer(
      {Key? key, required this.label, required this.category})
      : super(key: key);
  final String label;
  final String category;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        SelectInstitutionProvider().saveCategory(category);
        navigationToScreen(
            context,
            SelectInstitutionScreen(
              label: label,
            ));
      },
      child: Container(
        decoration: boxShadow,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              "assets/images/nanny_image.png",
              height: getProportionateScreenHeight(100),
              width: getProportionateScreenWidth(100),
            ),
            const HorizontalBox(width: 24),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  AppLocalizations.of(context)!.i_am_a.toString(),
                  style: subTitleStyle()
                      .copyWith(fontSize: getProportionateScreenWidth(20)),
                ),
                Text(
                  label,
                  style: subTitleStyle()
                      .copyWith(fontSize: getProportionateScreenWidth(26)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
