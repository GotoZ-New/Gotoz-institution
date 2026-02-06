import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../constants/api_url.dart';
import '../../../constants/colors.dart';
import '../../../constants/text_style.dart';
import '../../../helper/utils/navigation.dart';
import '../../../helper/utils/size_config.dart';
import '../../../provider/auth/profile_provider.dart';
import '../../../widgets/custom_widgets/box/horizontal_box.dart';
import '../../../widgets/custom_widgets/box/vertical_box.dart';
import '../../../widgets/custom_widgets/button/custom_button.dart';
import '../../../widgets/custom_widgets/button/text_button.dart';
import '../../../widgets/custom_widgets/dialog/custom_dialog.dart';
import '../../../widgets/custom_widgets/image/custom_circular_avatar.dart';
import '../../../widgets/custom_widgets/tile/custom_profile_details.dart';
import '../../../widgets/custom_widgets/tile/list_tile.dart';
import '../../teacher_module_screen/profile/profile_screen.dart';
import '../app_language.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return Scaffold(
        backgroundColor: CustomColor.backgroundColor,
        appBar: AppBar(
          title: Text(
            "Profile",
            style: headingTextStyle().copyWith(fontSize: 20),
          ),
        ),
        body: ListView(
          shrinkWrap: true,
          children: [
            FutureBuilder(
                future: Provider.of<ProfileProvider>(context, listen: false)
                    .getProfile(),
                builder: (context, dataSnapshot) {
                  if (dataSnapshot.connectionState == ConnectionState.waiting) {
                    return const ProfileSkeltonUI();
                  } else {
                    if (dataSnapshot.error != null) {
                      return const Center(
                        child: Text('An error occured'),
                      );
                    } else {
                      return Consumer<ProfileProvider>(
                        builder: (context, pro, child) => Padding(
                          padding: const EdgeInsets.all(0.0),
                          child: Container(
                            color: Colors.white,
                            child: Column(
                              children: [
                                CustomCircularAvatar(
                                    isImage: pro.isImage,
                                    profilePhoto: pro.isImage
                                        ? pro.imageUrl!
                                        : "assets/icons/default_image.png"),
                                const VerticalBox(height: 56),
                                ProfileDetails(
                                    profileLabel: "Name",
                                    profileValue:
                                        ": ${pro.name == "" ? "" : pro.name}"),
                                const VerticalBox(height: 24),
                                ProfileDetails(
                                    profileLabel: "Employee Id",
                                    profileValue:
                                        ": ${pro.employeeId == "" ? "" : pro.employeeId}"),
                                const VerticalBox(height: 24),
                                ProfileDetails(
                                    profileLabel: "Mobile number",
                                    profileValue:
                                        ": ${pro.mobileNumber == "" ? "" : pro.mobileNumber}"),
                                pro.className == null
                                    ? const SizedBox.shrink()
                                    : const VerticalBox(height: 24),
                                pro.className == null
                                    ? const SizedBox.shrink()
                                    : ProfileDetails(
                                        profileLabel: "Class",
                                        profileValue: ": ${pro.className}"),
                                const VerticalBox(height: 24),
                              ],
                            ),
                          ),
                        ),
                      );
                    }
                  }
                }),
            const VerticalBox(height: 16),
            Container(
              color: Colors.white,
              child: Column(
                children: [
                  CustomListTile(
                    onTap: () {
                      navigationToScreen(context, AppLanguage());
                    },
                    icon: Iconsax.translate,
                    label: "App Language",
                  ),
                  CustomListTile(
                    onTap: () async {
                      var url = Uri.parse(APIUrl.aboutUrl);
                      if (await canLaunchUrl(url)) {
                        await launchUrl(url);
                      } else {
                        throw "Could not launch $url";
                      }
                    },
                    icon: Iconsax.info_circle,
                    label: "About",
                  ),
                ],
              ),
            ),
            const VerticalBox(height: 16),
            GestureDetector(
                onTap: () {
                  showDialog(
                      barrierColor: const Color.fromRGBO(0, 0, 0, 0.3),
                      context: context,
                      builder: (context) => CustomDialogBox(
                            child: Row(
                              children: [
                                HorizontalBox(
                                    width: getProportionateScreenWidth(16)),
                                Expanded(
                                    child: CustomButton(
                                        onTap: () {
                                          Navigator.pop(context);
                                        },
                                        label: "Cancel",
                                        backgroundColor: Colors.white,
                                        textColor: Colors.black,
                                        borderRadius: 12,
                                        isEnabled: true,
                                        textSize: 16,
                                        verticalPadding: 12,
                                        width: SizeConfig.screenWidth / 2.8)),
                                HorizontalBox(
                                    width: getProportionateScreenWidth(16)),
                                Expanded(
                                    child: CustomButton(
                                        onTap: () async {
                                          ProfileProvider().logout(context);
                                        },
                                        label: "Confirm",
                                        isEnabled: true,
                                        borderRadius: 12,
                                        textSize: 16,
                                        verticalPadding: 12,
                                        width: SizeConfig.screenWidth / 2.8)),
                                HorizontalBox(
                                    width: getProportionateScreenWidth(16)),
                              ],
                            ),
                            title: "Logout",
                            subTitle: "Are you sure that you want to Logout?",
                          ));
                },
                child: TextButtonWidget(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Text("Logout",
                        style: headingTextStyle().copyWith(
                            color: CustomColor.textButtonColor,
                            fontSize: getProportionateScreenWidth(18),
                            letterSpacing: 0.4)),
                  ),
                ))
          ],
        ));
  }
}
