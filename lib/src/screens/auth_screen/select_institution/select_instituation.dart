import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:provider/provider.dart';

import '../../../constants/colors.dart';
import '../../../constants/text_style.dart';
import '../../../helper/utils/size_config.dart';
import '../../../provider/auth/select_institution_provider.dart';
import '../../../widgets/custom_widgets/app_bar.dart';
import '../../../widgets/custom_widgets/button/custom_button.dart';
import '../../../widgets/custom_widgets/button/radio_button.dart';
import '../../../widgets/custom_widgets/loaders/loader.dart';
import '../../common_screen/no_internet_screen.dart';
import '../../common_screen/no_records.dart';

class SelectInstitutionScreen extends StatefulWidget {
  const SelectInstitutionScreen({Key? key, required this.label})
      : super(key: key);
  final String label;
  @override
  State<SelectInstitutionScreen> createState() =>
      _SelectInstitutionScreenState();
}

class _SelectInstitutionScreenState extends State<SelectInstitutionScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      Provider.of<SelectInstitutionProvider>(context, listen: false)
          .loadData(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    // InternetConnectivityProvider internetConnectivityProvider =
    //     Provider.of<InternetConnectivityProvider>(context, listen: true);
    return SafeArea(
      child:
          Consumer<SelectInstitutionProvider>(builder: (context, provider, _) {
        return
            //  !internetConnectivityProvider.isNetworkAvailable
            //     ? const NoInternetScreen()
            //     :
            Provider.of<InternetConnectionStatus>(context) ==
                    InternetConnectionStatus.disconnected
                ? const NoInternetScreen()
                : provider.isLoad
                    ? const Scaffold(body: Loader())
                    : Scaffold(
                        backgroundColor: Colors.white,
                        appBar: appBarWithLeading(
                            "Select Institution", context, 0.0),
                        body: Padding(
                          padding: const EdgeInsets.only(top: 12),
                          child: Column(
                            children: [
                              const SelectInstitutionSearchField(),
                              Container(
                                height: 16,
                                width: MediaQuery.of(context).size.width,
                                decoration: const BoxDecoration(
                                  color: Colors.white,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Color.fromRGBO(0, 0, 0, 0.06),
                                      blurRadius: 4,
                                      offset: Offset(0, 2),
                                    )
                                  ],
                                ),
                              ),
                              const Expanded(child: InstitutionListWidget())
                            ],
                          ),
                        ),
                        bottomNavigationBar: const InstitutionConfirmButton(),
                      );
      }),
    );
  }
}

class InstitutionConfirmButton extends StatelessWidget {
  const InstitutionConfirmButton({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12),
      child:
          Consumer<SelectInstitutionProvider>(builder: (context, provider, _) {
        return SizedBox(
            height: getProportionateScreenHeight(60),
            child: CustomButton(
                verticalPadding: 16,
                width: SizeConfig.screenWidth,
                onTap: () {
                  provider.confirmTapped(context);
                },
                label: "Confirm",
                isEnabled: provider.isButtonEnabled));
      }),
    );
  }
}

class InstitutionListWidget extends StatelessWidget {
  const InstitutionListWidget({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<SelectInstitutionProvider>(builder: (context, pro, _) {
      return pro.searchInstitutionList.isEmpty
          ? const NoRecordScreen()
          : ListView(
              padding:
                  const EdgeInsets.symmetric(vertical: 8.0, horizontal: 8.0),
              children: List.generate(
                  pro.searchInstitutionList.length,
                  (index) => ListTile(
                        contentPadding: const EdgeInsets.only(
                            left: 16.0, right: 0.0, top: 0.0, bottom: 0.0),
                        onTap: () {
                          //

                          pro.listTileTapped(index);
                        },
                        leading: index == pro.initialIndex
                            ? const SelectRadioButton()
                            : const UnselectedRadioButton(),
                        title: Text(pro.searchInstitutionList[index]),
                      )));
    });
  }
}

class SelectInstitutionSearchField extends StatelessWidget {
  const SelectInstitutionSearchField({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<SelectInstitutionProvider>(builder: (context, pro, _) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: TextField(
          controller: pro.institutionController,
          decoration: InputDecoration(
              hintText: "Search",
              hintStyle: hintTextStyle(),
              prefixIcon: const Icon(
                Iconsax.search_normal_1,
                size: 22,
                color: Color.fromRGBO(5, 31, 50, 0.6),
              ),
              isDense: true,
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide:
                      BorderSide(color: CustomColor.textFieldBorderColor)),
              focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Colors.black))),
          cursorWidth: 1.2,
          cursorColor: Colors.black,
          onChanged: (value) {
            pro.onTextChanged(value);
          },
          style: headingTextStyle().copyWith(fontSize: 18),
        ),
      );
    });
  }
}
