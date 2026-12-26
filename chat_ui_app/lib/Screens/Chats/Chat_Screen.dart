import 'package:chat_ui_app/widgets/Chats_AppBar_widget.dart';
import 'package:chat_ui_app/widgets/chat__switcher.dart';
import 'package:chat_ui_app/widgets/chat_floating_Action_button.dart';
import 'package:material_ui/material_ui.dart';

class ChatScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  ShowChat selected = .Messages;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ChatsAppBarWidget(context),
      floatingActionButton: ChatFloatingActionButton(press: () {}),
      body: Column(
        mainAxisAlignment: .start,
        crossAxisAlignment: .center,
        children: [
          ChatSwitcher(
            isSelected: selected,
            onChanged: (ShowChat value) {
              setState(() {
                selected = value;
              });
            },
          ),
        ],
      ),
    );
  }
}
