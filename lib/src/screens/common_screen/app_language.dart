import 'package:flutter/material.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:locus_school/src/screens/common_screen/no_internet_screen.dart';
import 'package:provider/provider.dart';

import '../../helper/utils/size_config.dart';
import '../../widgets/custom_widgets/app_bar.dart';
import '../../widgets/custom_widgets/radio_button_list_tile.dart';

class AppLanguage extends StatelessWidget {
  AppLanguage({Key? key}) : super(key: key);
  final int currentLanguage = 1;

  final languageOptions = ["English", "ﻋﹷﺮﹶﺑﹻﻲﹾ"];
  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return Provider.of<InternetConnectionStatus>(context) ==
            InternetConnectionStatus.disconnected
        ? const NoInternetScreen()
        : Scaffold(
            backgroundColor: Colors.white,
            appBar: appBarWithLeading2("App Language", context),
            body: Padding(
                padding: const EdgeInsets.all(16.0),
                child: ListView(
                  shrinkWrap: true,
                  physics: const BouncingScrollPhysics(),
                  children: List.generate(
                      languageOptions.length,
                      (index) => Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            child: RadioListTiles(
                              isSelected: index == 0 ? true : false,
                              languageLabel: languageOptions[index],
                              isComingSoon: index != 0 ? true : false,
                            ),
                          )),
                )));
  }
}
