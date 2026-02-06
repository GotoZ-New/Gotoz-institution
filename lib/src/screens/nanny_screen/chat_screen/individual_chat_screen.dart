import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../../../cloud/chat/firebase_methods.dart';
import '../../../cloud/chat/model/message.dart';
import '../../../constants/colors.dart';
import '../../../constants/text_style.dart';
import '../../../widgets/custom_widgets/box/horizontal_box.dart';
import '../../../widgets/custom_widgets/box/vertical_box.dart';

class IndividualChatScreen extends StatelessWidget {
  const IndividualChatScreen(
      {super.key,
      required this.receiverImage,
      required this.senderImage,
      required this.userName,
      required this.senderId,
      required this.receiverId});
  final String receiverImage;
  final String senderImage;
  final String userName;
  final String senderId;
  final String receiverId;
  Widget messageList() {
    return StreamBuilder(
      stream: FirebaseFirestore.instance
          .collection("chats")
          .doc(senderId)
          .collection(receiverId)
          .orderBy("timestamp")
          .snapshots(),
      builder: (context, AsyncSnapshot<QuerySnapshot> snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const SizedBox.expand();
        }
        List<QueryDocumentSnapshot> messageDocs = snapshot.data!.docs;
        return messageDocs.isEmpty
            ? const Center(
                child: Text("Say Hi!"),
              )
            : ListView.builder(
                padding: const EdgeInsets.all(10),
                itemCount: messageDocs.length,
                itemBuilder: (context, index) =>
                    messageBubble(messageDocs[index], context),
              );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustomColor.backgroundColor,
      appBar: AppBar(
        elevation: 0,
        automaticallyImplyLeading: true,
        leadingWidth: 24,
        backgroundColor: Colors.white,
        title: Text(userName),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.phone_rounded)),
          IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.more_vert_rounded,
              )),
        ],
      ),
      body: Column(
        children: [
          Flexible(child: messageList()),
          // Expanded(
          //   child: ListView.builder(
          //     itemCount: messages.length,
          //     shrinkWrap: true,
          //     padding: const EdgeInsets.only(top: 10, bottom: 10),
          //     itemBuilder: (context, index) {
          //       return Container(
          //         padding: const EdgeInsets.only(
          //             left: 14, right: 14, top: 10, bottom: 10),
          //         child: Align(
          //           alignment: (messages[index].messageType == "receiver"
          //               ? Alignment.topLeft
          //               : Alignment.topRight),
          //           child: Row(
          //             crossAxisAlignment: CrossAxisAlignment.end,
          //             children: [
          //               messages[index].messageType == "receiver"
          //                   ? Column(
          //                       children: [
          //                         ClipRRect(
          //                           borderRadius: BorderRadius.circular(5),
          //                           child: SizedBox.fromSize(
          //                               size: const Size.fromRadius(12),
          //                               child: Image.asset(
          //                                 receiverImage,
          //                                 fit: BoxFit.cover,
          //                               )),
          //                         ),
          //                         const VerticalBox(height: 5),
          //                         const Text("")
          //                       ],
          //                     )
          //                   : const SizedBox(),
          //               const HorizontalBox(width: 20),
          //               Expanded(
          //                 child: Column(
          //                   children: [
          //                     Align(
          //                       alignment:
          //                           (messages[index].messageType == "receiver"
          //                               ? Alignment.topLeft
          //                               : Alignment.topRight),
          //                       child: Container(
          //                         decoration: BoxDecoration(
          //                           borderRadius: messages[index].messageType ==
          //                                   "receiver"
          //                               ? const BorderRadius.only(
          //                                   bottomRight: Radius.circular(15.0),
          //                                   topRight: Radius.circular(15.0),
          //                                   topLeft: Radius.circular(15.0),
          //                                 )
          //                               : const BorderRadius.only(
          //                                   bottomLeft: Radius.circular(15.0),
          //                                   topRight: Radius.circular(15.0),
          //                                   topLeft: Radius.circular(15.0),
          //                                 ),
          //                           color: (messages[index].messageType ==
          //                                   "receiver"
          //                               ? const Color.fromRGBO(255, 255, 255, 1)
          //                               : const Color.fromRGBO(
          //                                   255, 207, 47, 0.4)),
          //                         ),
          //                         padding: const EdgeInsets.all(16),
          //                         child: Text(
          //                           messages[index].messageContent,
          //                           style: const TextStyle(fontSize: 15),
          //                         ),
          //                       ),
          //                     ),
          //                     const VerticalBox(height: 5),
          //                     Align(
          //                         alignment:
          //                             messages[index].messageType == "receiver"
          //                                 ? Alignment.topLeft
          //                                 : Alignment.topRight,
          //                         child: Text(
          //                           "  10:56",
          //                           style: subTitleStyle().copyWith(
          //                               color:
          //                                   const Color.fromRGBO(0, 0, 0, 0.3)),
          //                         ))
          //                   ],
          //                 ),
          //               ),
          //               const HorizontalBox(width: 24),
          //               messages[index].messageType == "sender"
          //                   ? Column(
          //                       children: [
          //                         ClipRRect(
          //                           borderRadius: BorderRadius.circular(5),
          //                           child: SizedBox.fromSize(
          //                               size: const Size.fromRadius(12),
          //                               child: Image.asset(
          //                                 senderImage,
          //                                 fit: BoxFit.cover,
          //                               )),
          //                         ),
          //                         const VerticalBox(height: 5),
          //                         const Text("")
          //                       ],
          //                     )
          //                   : const SizedBox(),
          //             ],
          //           ),
          //         ),
          //       );
          //     },
          //   ),
          // ),
          ChatTextFieldWidget(
            senderId: senderId,
            receiverId: receiverId,
          ),
        ],
      ),
    );
  }

  Widget messageBubble(snapshot, BuildContext context) {
    bool _isTextMessage = true;
    Message _message = Message.fromMap(snapshot.data());

    bool _isSender = _message.senderId == senderId;
    Radius _messageRadius = const Radius.circular(20);
    DateTime dt = (_message.timestamp).toDate();
    return Column(
      children: [
        Container(
          padding:
              const EdgeInsets.only(left: 14, right: 14, top: 10, bottom: 10),
          child: Align(
            alignment: (!_isSender ? Alignment.topLeft : Alignment.topRight),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                !_isSender
                    ? Column(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(5),
                            child: SizedBox.fromSize(
                                size: const Size.fromRadius(12),
                                child: Image.asset(
                                  receiverImage,
                                  fit: BoxFit.cover,
                                )),
                          ),
                          const VerticalBox(height: 5),
                          const Text("")
                        ],
                      )
                    : const SizedBox(),
                const HorizontalBox(width: 20),
                Expanded(
                  child: Column(
                    children: [
                      Align(
                        alignment: (!_isSender
                            ? Alignment.topLeft
                            : Alignment.topRight),
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: !_isSender
                                ? const BorderRadius.only(
                                    bottomRight: Radius.circular(15.0),
                                    topRight: Radius.circular(15.0),
                                    topLeft: Radius.circular(15.0),
                                  )
                                : const BorderRadius.only(
                                    bottomLeft: Radius.circular(15.0),
                                    topRight: Radius.circular(15.0),
                                    topLeft: Radius.circular(15.0),
                                  ),
                            color: (!_isSender
                                ? const Color.fromRGBO(255, 255, 255, 1)
                                : const Color.fromRGBO(255, 207, 47, 0.4)),
                          ),
                          padding: const EdgeInsets.all(16),
                          child: Text(
                            _message.message,
                            style: const TextStyle(fontSize: 15),
                          ),
                        ),
                      ),
                      const VerticalBox(height: 5),
                      Align(
                          alignment: !_isSender
                              ? Alignment.topLeft
                              : Alignment.topRight,
                          child: Text(
                            dt.toString().substring(10, 16),
                            style: subTitleStyle().copyWith(
                                color: const Color.fromRGBO(0, 0, 0, 0.3)),
                          ))
                    ],
                  ),
                ),
                const HorizontalBox(width: 24),
                _isSender
                    ? Column(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(5),
                            child: SizedBox.fromSize(
                                size: const Size.fromRadius(12),
                                child: Image.asset(
                                  senderImage,
                                  fit: BoxFit.cover,
                                )),
                          ),
                          const VerticalBox(height: 5),
                          const Text("")
                        ],
                      )
                    : const SizedBox(),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class ChatTextFieldWidget extends StatefulWidget {
  const ChatTextFieldWidget({
    Key? key,
    required this.senderId,
    required this.receiverId,
  }) : super(key: key);
  final String senderId;
  final String receiverId;
  @override
  State<ChatTextFieldWidget> createState() => _ChatTextFieldWidgetState();
}

class _ChatTextFieldWidgetState extends State<ChatTextFieldWidget> {
  late TextEditingController chatTextEditingController;
  final FirebaseMethods firebase = FirebaseMethods();
  @override
  void initState() {
    chatTextEditingController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    chatTextEditingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(left: 16, bottom: 10, top: 10, right: 16),
      width: double.infinity,
      color: Colors.white,
      child: Row(
        children: <Widget>[
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(6),
                  border:
                      Border.all(color: const Color.fromRGBO(5, 31, 50, 0.3))),
              child: TextField(
                controller: chatTextEditingController,
                decoration: InputDecoration(
                    hintText: " Type Here",
                    hintStyle: subTitleStyle()
                        .copyWith(color: const Color.fromRGBO(0, 0, 0, 0.4)),
                    contentPadding:
                        const EdgeInsets.only(top: 0, bottom: 0, left: 10),
                    border: InputBorder.none),
              ),
            ),
          ),
          const HorizontalBox(width: 11),
          InkWell(
            onTap: () {
              if (chatTextEditingController.text.trim() == "") {
              } else {
                sendMessage(context, chatTextEditingController.text,
                    widget.senderId, widget.receiverId);
                chatTextEditingController.clear();
              }
            },
            child: Container(
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: CustomColor.yellowColor),
              child: const Padding(
                  padding: EdgeInsets.all(12.0),
                  child: ImageIcon(
                    AssetImage(
                      "assets/icons/send.png",
                    ),
                    size: 24,
                  )),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> sendMessage(
      BuildContext ctx, String message, String sId, String rId) async {
    // setState(() => _isTyping = false);
    //_textFieldController.clear();
    FocusScope.of(context).unfocus();
    await firebase.addMessageToDb(
      Message(
        message: message,
        receiverId: rId,
        senderId: sId,
        timestamp: Timestamp.now(),
      ),
      ctx,
    );
  }
}
