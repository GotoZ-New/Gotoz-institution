import 'package:cloud_firestore/cloud_firestore.dart';

class Message {
  final String message;
  final String senderId;
  final String receiverId;
  final Timestamp timestamp;
  Message({
    required this.message,
    required this.senderId,
    required this.receiverId,
    required this.timestamp,
  });

  Map<String, dynamic> toMap() {
    return {
      'senderId': senderId,
      'receiverId': receiverId,
      'message': message,
      'timestamp': timestamp,
    };
  }

//  factory Message.fromMap(Map<String, dynamic> map) {
//     message = map['message'];
//     receiverId = map['receiverId'];
//     senderId = map['senderId'];
//     timestamp = map['timestamp'];

//   }
  factory Message.fromMap(Map<String, dynamic> json) => Message(
        message: json["message"],
        receiverId: json['receiverId'],
        senderId: json['senderId'],
        timestamp: json['timestamp'],
      );
}
