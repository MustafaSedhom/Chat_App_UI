import 'package:chat_ui_app/Local_Data_Base/last_chats.dart';
import 'package:chat_ui_app/Models/Chat_Model.dart';
import 'package:chat_ui_app/Screens/Message/Message_Screen.dart';
import 'package:chat_ui_app/Themes/Const_Colors.dart';
import 'package:chat_ui_app/widgets/Chats_AppBar_widget.dart';
import 'package:chat_ui_app/widgets/chat__switcher.dart';
import 'package:chat_ui_app/widgets/chat_floating_Action_button.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

class ChatScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  ShowChat selected = .Messages;
  bool is_loading = false;
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      setState(() {
        is_loading = true;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ChatsAppBarWidget(context),
      floatingActionButton: ChatFloatingActionButton(press: () {}),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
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
            Expanded(
              child: Center(
                child: (!is_loading)
                    ? CircularProgressIndicator()
                    : ListView.builder(
                        itemCount: LastChats.last_chats.length,
                        itemBuilder: (context, index) {
                          ChatModel element = LastChats.last_chats[index];
                          return ListTile(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => MessageScreen(msg: element,),
                                ),
                              );
                            },
                            leading: Image.asset(element.imgSrc),
                            title: Text(
                              element.name,
                              style: TextStyle(
                                overflow: TextOverflow.ellipsis,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            subtitle: Text(
                              element.last_message.content.toString(),
                              style: TextStyle(
                                overflow: TextOverflow.ellipsis,
                                fontWeight: FontWeight.w300,
                              ),
                            ),
                            trailing: Column(
                              mainAxisAlignment: .start,
                              crossAxisAlignment: .end,
                              children: [
                                Text(
                                  element.last_message.time.toString(),
                                  style: TextStyle(
                                    overflow: TextOverflow.ellipsis,
                                    fontWeight: FontWeight.w300,
                                  ),
                                ),
                                Gap(5),
                                (element.unRead_msg <= 0)
                                    ? SizedBox.shrink()
                                    : CircleAvatar(
                                        backgroundColor: K_Main_Blue_Color,
                                        radius: 10,
                                        child: Center(
                                          child: Text(
                                            element.unRead_msg.toString(),
                                            style: TextStyle(
                                              color:
                                                  K_Main_Background_Light_Color,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 10,
                                            ),
                                          ),
                                        ),
                                      ),
                              ],
                            ),
                          );
                        },
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
