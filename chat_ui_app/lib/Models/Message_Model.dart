enum MessageType { Text, Video, Photo, Voice }

enum MessageSeen { Not_Send, Send, Showed }

class MessageModel {
  final content;
  final String time;
  final MessageType type;
  final MessageSeen? seen;
  MessageModel({
    required this.content,
    required this.time,
    required this.type,
    this.seen,
  });
}
