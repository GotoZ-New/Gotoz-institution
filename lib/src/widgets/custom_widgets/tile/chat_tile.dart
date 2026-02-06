import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../constants/api_url.dart';
import '../../../helper/utils/call.dart';
import '../box/horizontal_box.dart';
import '../box/vertical_box.dart';
import '../button/circle_icon_button.dart';
import '../text/sub_title_text.dart';
import '../text/title_text.dart';

class ChatTileCard extends StatelessWidget {
  const ChatTileCard({
    Key? key,
    required this.imageUrl,
    required this.name,
    required this.idNo,
    required this.stopId,
    required this.phoneNumber,
    required this.isImage,
  }) : super(key: key);
  final String? imageUrl;
  final String name;
  final String idNo;
  final String stopId;
  final String phoneNumber;
  final bool isImage;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: SizedBox.fromSize(
              size: const Size.fromRadius(32),
              child: isImage == false
                  ? Image.asset("assets/icons/default_image.png",
                      fit: BoxFit.fill)
                  : CachedNetworkImage(
                      imageUrl: APIUrl.imageBaseUrl + imageUrl!,
                      imageBuilder: (context, imageProvider) => Container(
                        height: 32,
                        width: 32,
                        decoration: BoxDecoration(
                          // shape: BoxShape.circle,
                          image: DecorationImage(
                            image: imageProvider,
                            fit: BoxFit.fill,
                          ),
                        ),
                      ),
                      placeholder: (context, url) => const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            color: Colors.yellow,
                          )),
                      errorWidget: (context, url, error) =>
                          const Icon(Icons.error),
                    ),
            ),
          ),
          const HorizontalBox(width: 8),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TitleTextWidget(
                title: name.toString(),
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
              const VerticalBox(height: 6),
              SubTitleWidget(
                label: idNo,
                fontSize: 12,
              ),
              const VerticalBox(height: 6),
              Row(
                children: [
                  const Icon(
                    Icons.location_on,
                    size: 14,
                  ),
                  const HorizontalBox(width: 4),
                  SubTitleWidget(
                    label: stopId,
                    fontSize: 12,
                  ),
                ],
              )
            ],
          ),
          const Spacer(),
          // InkWell(
          //   onTap: () {
          //     // navigationToScreen(
          //     //     context,
          //     //     IndividualChatScreen(
          //     //         senderId: "SNC0302",
          //     //         receiverId: idNo,
          //     //         userName: name,
          //     //         receiverImage: imageUrl,
          //     //         senderImage: "assets/images/profile/nanny.jpg"));
          //   },
          //   child: const CircleIconButton(
          //     imageUrl: "chat.png",
          //   ),
          // ),
          const HorizontalBox(width: 20),
          InkWell(
            onTap: () {
              CallHelper().makePhoneCall(phoneNumber);
            },
            child: const CircleIconButton(
              imageUrl: "phone.png",
            ),
          )
        ],
      ),
    );
  }
}
