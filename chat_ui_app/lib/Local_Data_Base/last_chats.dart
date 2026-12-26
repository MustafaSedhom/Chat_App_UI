import 'package:chat_ui_app/Models/Chat_Model.dart';
import 'package:chat_ui_app/Models/Message_Model.dart';

class LastChats {
  static List<ChatModel> last_chats = [
    ChatModel(
      imgSrc: "lib/Assets/Images/1.png",
      name: "Ahmed",
      last_message: MessageModel(
        content: "What's up? How are you! 👋",
        time: "10:30 AM",
        type: MessageType.Text,
        seen: MessageSeen.Send,
      ),
      unRead_msg: 2,
    ),
    ChatModel(
      imgSrc: "lib/Assets/Images/2.png",
      name: "Sara",
      last_message: MessageModel(
        content: "That sounds amazing! 😍",
        time: "10:15 AM",
        type: MessageType.Text,
        seen: MessageSeen.Send,
      ),
      unRead_msg: 3,
    ),
    ChatModel(
      imgSrc: "lib/Assets/Images/3.png",
      name: "Omar",
      last_message: MessageModel(
        content: "See you tomorrow bro 🤝",
        time: "09:45 AM",
        type: MessageType.Text,
        seen: MessageSeen.Send,
      ),
      unRead_msg: 0,
    ),
    ChatModel(
      imgSrc: "lib/Assets/Images/4.png",
      name: "Mariam",
      last_message: MessageModel(
        content: "Thank you so much ❤️",
        time: "Yesterday",
        type: MessageType.Text,
        seen: MessageSeen.Send,
      ),
      unRead_msg: 1,
    ),
    ChatModel(
      imgSrc: "lib/Assets/Images/5.png",
      name: "Mostafa",
      last_message: MessageModel(
        content: "Hahaha that's hilarious 😂",
        time: "Yesterday",
        type: MessageType.Text,
        seen: MessageSeen.Send,
      ),
      unRead_msg: 0,
    ),
    ChatModel(
      imgSrc: "lib/Assets/Images/6.png",
      name: "Nour",
      last_message: MessageModel(
        content: "Good morning ☀️",
        time: "Monday",
        type: MessageType.Text,
        seen: MessageSeen.Send,
      ),
      unRead_msg: 4,
    ),
    ChatModel(
      imgSrc: "lib/Assets/Images/7.png",
      name: "Youssef",
      last_message: MessageModel(
        content: "Let's play tonight 🎮",
        time: "Monday",
        type: MessageType.Text,
        seen: MessageSeen.Send,
      ),
      unRead_msg: 2,
    ),
    ChatModel(
      imgSrc: "lib/Assets/Images/8.png",
      name: "Farah",
      last_message: MessageModel(
        content: "Congratulations! 🎉",
        time: "Sunday",
        type: MessageType.Text,
        seen: MessageSeen.Send,
      ),
      unRead_msg: 0,
    ),
    ChatModel(
      imgSrc: "lib/Assets/Images/9.png",
      name: "Khaled",
      last_message: MessageModel(
        content: "Send me the project when you're free 💻",
        time: "Saturday",
        type: MessageType.Text,
        seen: MessageSeen.Send,
      ),
      unRead_msg: 1,
    ),
  ];
}
