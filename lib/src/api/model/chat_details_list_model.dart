class ChatMessage {
  String messageContent;
  String messageType;
  ChatMessage({required this.messageContent, required this.messageType});
}

List<ChatMessage> messages = [];
List<ChatMessage> messagess = [
  ChatMessage(messageContent: """HI""", messageType: "receiver"),
  ChatMessage(
      messageContent: """Lorem ipsum dolor sit amet, consectetur adipiscing""",
      messageType: "sender"),
  ChatMessage(
      messageContent: """Lorem ipsum dolor sit amet, consectetur adipiscing""",
      messageType: "receiver"),
  ChatMessage(
      messageContent: """Lorem ipsum dolor sit amet, consectetur adipiscing""",
      messageType: "sender"),
  ChatMessage(
      messageContent: """Lorem ipsum dolor sit amet, consectetur adipiscing""",
      messageType: "receiver"),
  ChatMessage(
      messageContent: """Lorem ipsum dolor sit amet, consectetur adipiscing""",
      messageType: "sender"),
  ChatMessage(
      messageContent: """Lorem ipsum dolor sit amet, consectetur adipiscing""",
      messageType: "receiver"),
  ChatMessage(
      messageContent: "Is there any thing wrong?", messageType: "sender"),
  ChatMessage(
      messageContent: """Lorem ipsum dolor sit amet, consectetur adipiscing""",
      messageType: "receiver"),
  ChatMessage(
      messageContent: """Lorem ipsum dolor sit amet, consectetur adipiscing""",
      messageType: "receiver"),
];
