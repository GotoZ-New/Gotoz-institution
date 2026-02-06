import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'model/contact.dart';
import 'model/message.dart';

class FirebaseMethods {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final _messageCollection = _firestore.collection("chats");
  final _userCollection = _firestore.collection("user");

  Future<void> addMessageToDb(
    Message message,
    BuildContext ctx, {
    bool isImage = false,
  }) async {
    try {
      Map<String, dynamic> messageMap = message.toMap();
      await _messageCollection
          .doc(message.senderId)
          .collection(message.receiverId)
          .add(messageMap);
      Timestamp time = Timestamp.now();
      await addToSenderContacts(message.senderId, message.receiverId, time);

      await addToReceiverContacts(message.senderId, message.receiverId, time);
      await _messageCollection
          .doc(message.receiverId)
          .collection(message.senderId)
          .add(messageMap);
    } on PlatformException catch (err) {
    } catch (err) {}
  }

  Future<void> addToSenderContacts(
    String senderId,
    String receiverId,
    currentTime,
  ) async {
    DocumentSnapshot senderSnapshot = await _userCollection
        .doc(senderId)
        .collection("contacts")
        .doc(receiverId)
        .get();

    if (!senderSnapshot.exists) {
      await _userCollection
          .doc(senderId)
          .collection("contacts")
          .doc(receiverId)
          .set(Contact(uid: receiverId, addedOn: currentTime).toMap());
    }
  }

  Future<void> addToReceiverContacts(
    String senderId,
    String receiverId,
    currentTime,
  ) async {
    DocumentSnapshot receiverSnapshot = await _userCollection
        .doc(receiverId)
        .collection("contacts")
        .doc(senderId)
        .get();

    if (!receiverSnapshot.exists) {
      await _userCollection
          .doc(receiverId)
          .collection("contacts")
          .doc(senderId)
          .set(Contact(uid: senderId, addedOn: currentTime).toMap());
    }
  }
}
