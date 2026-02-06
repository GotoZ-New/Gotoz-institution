import 'package:cloud_firestore/cloud_firestore.dart';

class Contact {
  String uid;
  Timestamp addedOn;
  Contact({required this.uid, required this.addedOn});

  Map<String, dynamic> toMap() {
    return {'uid': uid, 'addedOn': addedOn};
  }

  factory Contact.fromMap(Map<String, dynamic> json) => Contact(
        uid: json["message"],
        addedOn: json["addedOn"],
      );
}
