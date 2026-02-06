import 'package:flutter/material.dart';
import '../../../constants/colors.dart';
import '../../../constants/text_style.dart';

import '../../../helper/utils/size_config.dart';
import '../../../widgets/custom_widgets/box/horizontal_box.dart';
import '../../../widgets/custom_widgets/box/vertical_box.dart';

class NannyMainChatScreen extends StatelessWidget {
  const NannyMainChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          "Chats",
          style: headingTextStyle()
              .copyWith(fontSize: 24, color: CustomColor.buttonBackground),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const VerticalBox(height: 12),
            const ChatCardTile(
              backgroundColor: Color.fromRGBO(255, 207, 47, 0.05),
              chatImage:
                  "https://s3-alpha-sig.figma.com/img/c4ee/33ea/5fe782cae156445832babdc609a0c77e?Expires=1665360000&Signature=IzzA37UmgMb3QI6G1BciiiQFjVeUo3oMJAEen3hcSvPKs4iRf-la~4l4M-s0YTeVaJie59INEECXY6Qs3DCtRXxf~0yCxBBGKko6K2HXUigRxgkgPR3ev3F82rvcH11Vsm0A8vD-fk5ToH5PbssD8QRmtVtKzxiBbfv20tKm-CldDNfZq~EKf4zAQeEe0yau2ozdx9BpAyZx5K7KNGBZvcRFLAnCUXqT0U751s3Xr~c1Pf0ip-~-zzJmU4j0xKruCSuJY-1ozS~E-mgtGqLdwMGsHuVQwJAxxytHpD2TDIiDAU8DE3z8WfOOk3yZMIo7BSduYbVcZVmd3PSm5l0vuw__&Key-Pair-Id=APKAINTVSUGEWH5XD5UA",
              profileName: "Admin",
              message: "Message",
            ),
            const VerticalBox(height: 24),
            Padding(
              padding: const EdgeInsets.only(left: 16, right: 16),
              child: Text(
                "Parent Chats",
                style: subTitleStyle().copyWith(
                  fontSize: 16,
                  color: const Color.fromRGBO(5, 31, 50, 0.7),
                ),
              ),
            ),
            InkWell(
                onTap: () {},
                child: const ChatCardTile(
                  chatImage:
                      "https://s3-alpha-sig.figma.com/img/c4ee/33ea/5fe782cae156445832babdc609a0c77e?Expires=1665360000&Signature=IzzA37UmgMb3QI6G1BciiiQFjVeUo3oMJAEen3hcSvPKs4iRf-la~4l4M-s0YTeVaJie59INEECXY6Qs3DCtRXxf~0yCxBBGKko6K2HXUigRxgkgPR3ev3F82rvcH11Vsm0A8vD-fk5ToH5PbssD8QRmtVtKzxiBbfv20tKm-CldDNfZq~EKf4zAQeEe0yau2ozdx9BpAyZx5K7KNGBZvcRFLAnCUXqT0U751s3Xr~c1Pf0ip-~-zzJmU4j0xKruCSuJY-1ozS~E-mgtGqLdwMGsHuVQwJAxxytHpD2TDIiDAU8DE3z8WfOOk3yZMIo7BSduYbVcZVmd3PSm5l0vuw__&Key-Pair-Id=APKAINTVSUGEWH5XD5UA",
                  profileName: "Aaliyah",
                  message: "We will be reaching by 3:45pm",
                )),
            const ChatCardTile(
              chatImage:
                  "https://s3-alpha-sig.figma.com/img/c4ee/33ea/5fe782cae156445832babdc609a0c77e?Expires=1665360000&Signature=IzzA37UmgMb3QI6G1BciiiQFjVeUo3oMJAEen3hcSvPKs4iRf-la~4l4M-s0YTeVaJie59INEECXY6Qs3DCtRXxf~0yCxBBGKko6K2HXUigRxgkgPR3ev3F82rvcH11Vsm0A8vD-fk5ToH5PbssD8QRmtVtKzxiBbfv20tKm-CldDNfZq~EKf4zAQeEe0yau2ozdx9BpAyZx5K7KNGBZvcRFLAnCUXqT0U751s3Xr~c1Pf0ip-~-zzJmU4j0xKruCSuJY-1ozS~E-mgtGqLdwMGsHuVQwJAxxytHpD2TDIiDAU8DE3z8WfOOk3yZMIo7BSduYbVcZVmd3PSm5l0vuw__&Key-Pair-Id=APKAINTVSUGEWH5XD5UA",
              profileName: "Aaliyah",
              message:
                  "Library:'package:locus_school/src/screens/nanny_screen/chat_screen/chat_m ",
            ),
          ],
        ),
      ),
    );
  }
}

class ChatCardTile extends StatelessWidget {
  const ChatCardTile({
    super.key,
    required this.chatImage,
    required this.profileName,
    required this.message,
    this.backgroundColor = Colors.white,
  });
  final String chatImage;
  final String profileName;
  final String message;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: backgroundColor,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: SizedBox.fromSize(
                      size: const Size.fromRadius(30),
                      child: Image.network(
                        chatImage,
                        fit: BoxFit.cover,
                      )),
                ),
                const HorizontalBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(profileName,
                          style: headingTextStyle().copyWith(
                              fontSize: getProportionateScreenWidth(14))),
                      const VerticalBox(height: 15),
                      Text(
                        message,
                        overflow: TextOverflow.ellipsis,
                        style: subTitleStyle().copyWith(
                          color: const Color.fromRGBO(5, 31, 50, 0.6),
                        ),
                      )
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      "07:32 am",
                      style: subTitleStyle().copyWith(
                        color: const Color.fromRGBO(5, 31, 50, 0.6),
                      ),
                    ),
                    const VerticalBox(height: 8),
                    Align(
                      alignment: Alignment.bottomRight,
                      child: CircleAvatar(
                        backgroundColor: const Color.fromRGBO(255, 207, 47, 1),
                        radius: getProportionateScreenHeight(10),
                        child: const Text("1"),
                      ),
                    )
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
