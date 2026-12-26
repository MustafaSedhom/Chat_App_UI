enum MessageType { Text, Video, Photo, Voice }

enum MessageSeen { Not_Send, Send, Showed }

enum messageFrom { me, friend }

class MessageModel {
  final content;
  final String time;
  final MessageType type;
  final MessageSeen? seen;
  final messageFrom? from;
  MessageModel({
    required this.content,
    required this.time,
    required this.type,
    this.seen,
    this.from,
  });
}
