import 'package:chat_ui_app/Models/Message_Model.dart';

class ChatModel {
  final String imgSrc;
  final String name;
  final MessageModel last_message;
  final int unRead_msg;

  new({
    required this.imgSrc,
    required this.name,
    required this.last_message,
    required this.unRead_msg,
  });
}
