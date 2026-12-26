import 'package:chat_ui_app/Models/Chat_Model.dart';
import 'package:chat_ui_app/Models/Message_Model.dart';

class LastChats {
  static ChatModel _chat(
    int image,
    String name,
    String message,
    String time,
    int unread,
  ) {
    return ChatModel(
      imgSrc: 'lib/Assets/Images/$image.png',
      name: name,
      last_message: MessageModel(
        content: message,
        time: time,
        type: MessageType.Text,
        seen: MessageSeen.Send,
      ),
      unRead_msg: unread,
    );
  }

  static List<ChatModel> last_chats = [
    ChatModel(
      imgSrc: 'lib/Assets/Images/4.png',
      name: "Mustafa5",
      last_message: MessageModel(
        content: "Hello",
        time: "10:10 PM",
        type: MessageType.Photo,
        seen: MessageSeen.Send,
      ),
      unRead_msg: 10,
    ),
    ChatModel(
      imgSrc: 'lib/Assets/Images/8.png',
      name: "Mustafa1",
      last_message: MessageModel(
        content: "Hello",
        time: "10:10 PM",
        type: MessageType.Voice,
        seen: MessageSeen.Send,
      ),
      unRead_msg: 10,
    ),
    ChatModel(
      imgSrc: 'lib/Assets/Images/4.png',
      name: "Mustafa90",
      last_message: MessageModel(
        content: "Hello",
        time: "10:10 PM",
        type: MessageType.Video,
        seen: MessageSeen.Send,
      ),
      unRead_msg: 10,
    ),
    _chat(1, 'Ahmed', "What's up? How are you! 👋", '10:30 AM', 2),
    _chat(2, 'Sara', 'That sounds amazing! 😍', '10:15 AM', 3),
    _chat(3, 'Omar', 'See you tomorrow bro 🤝', '09:45 AM', 0),
    _chat(4, 'Mariam', 'Thank you so much ❤️', 'Yesterday', 1),
    _chat(5, 'Mostafa', "Hahaha that's hilarious 😂", 'Yesterday', 0),
    _chat(6, 'Nour', 'Good morning ☀️', 'Monday', 4),
    _chat(7, 'Youssef', "Let's play tonight 🎮", 'Monday', 2),
    _chat(8, 'Farah', 'Congratulations! 🎉', 'Sunday', 0),
    _chat(9, 'Khaled', 'Send me the project when free 💻', 'Saturday', 1),

    _chat(1, 'Adam', 'I just finished the workout 💪', 'Friday', 2),
    _chat(2, 'Laila', 'Coffee tomorrow? ☕', 'Friday', 1),
    _chat(3, 'Hassan', 'The match was incredible ⚽', 'Thursday', 0),
    _chat(4, 'Aya', 'Happy birthday! 🎂', 'Thursday', 5),
    _chat(5, 'Karim', 'I sent you the files 📁', 'Wednesday', 0),
    _chat(6, 'Nada', "That's so cute 🥰", 'Wednesday', 2),
    _chat(7, 'Ali', 'On my way now 🚗', 'Tuesday', 1),
    _chat(8, 'Dina', 'Check out this song 🎧', 'Tuesday', 0),
    _chat(9, 'Ziad', 'Good night 🌙', 'Monday', 0),
  ];
}
