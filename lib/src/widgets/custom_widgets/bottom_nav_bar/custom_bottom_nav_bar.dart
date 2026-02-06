import 'package:flutter/material.dart';
import '../../../constants/text_style.dart';
import '../../ui_model/bottom_nav_model.dart';

import '../../../constants/colors.dart';
import '../../../helper/utils/size_config.dart';
import '../../../provider/common/bottom_provider.dart';
import '../box/vertical_box.dart';

class CustomBottomNavigationBar extends StatelessWidget {
  const CustomBottomNavigationBar({
    Key? key,
    required this.bottomProvider,
    required this.bottomList,
    required this.selectedItem,
  }) : super(key: key);

  final BottomProvider bottomProvider;
  final List<BottomNavBarModel> bottomList;
  final int selectedItem;

  @override
  Widget build(BuildContext context) {
    return Container(
        height: getProportionateScreenHeight(70),
        clipBehavior: Clip.hardEdge,
        decoration: const BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Color.fromRGBO(0, 0, 0, 0.06),
              blurRadius: 4,
              offset: Offset(0, -1),
            )
          ],
        ),
        child: Row(
          children: List.generate(
            bottomList.length,
            (index) => BottomNavbarItem(
              bottomProvider: bottomProvider,
              index: index,
              length: bottomList.length,
              iconData: bottomList[index].iconData,
              label: bottomList[index].labelData,
              selectedItem: selectedItem,
            ),
          ),
        ));
  }
}

class BottomNavbarItem extends StatelessWidget {
  const BottomNavbarItem({
    Key? key,
    required this.bottomProvider,
    required this.index,
    required this.length,
    required this.iconData,
    required this.label,
    required this.selectedItem,
    this.isStudentDetails = false,
  }) : super(key: key);

  final BottomProvider bottomProvider;
  final int index;
  final int length;
  final IconData iconData;
  final String label;
  final int selectedItem;
  final bool isStudentDetails;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: SizeConfig.screenWidth / length,
      child: InkWell(
        onTap: () {
          bottomProvider.changeDetailsNavigation(index, context);
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              iconData,
              color: selectedItem == index
                  ? CustomColor.buttonBackground
                  : CustomColor.bottomNavigationDisabledColor,
            ),
            VerticalBox(height: getProportionateScreenHeight(4)),
            Text(
              label,
              style: selectedItem == index
                  ? subTitleStyle().copyWith(
                      color: CustomColor.buttonBackground,
                      fontSize: getProportionateScreenWidth(16),
                      fontWeight: FontWeight.w500)
                  : subTitleStyle().copyWith(
                      color: CustomColor.bottomNavigationDisabledColor,
                      fontSize: getProportionateScreenWidth(14),
                      fontWeight: FontWeight.w500),
            )
          ],
        ),
      ),
    );
  }
}
