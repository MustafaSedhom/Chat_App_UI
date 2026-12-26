import 'package:chat_ui_app/Constants/Constant_Icons.dart';
import 'package:chat_ui_app/Local_Data_Base/messages_in_chats.dart';
import 'package:chat_ui_app/Models/Chat_Model.dart';
import 'package:chat_ui_app/Models/Message_Model.dart';
import 'package:chat_ui_app/Screens/Message/voice_chat_widget.dart';
import 'package:chat_ui_app/Themes/Const_Colors.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class MessageScreen extends StatefulWidget {
  final ChatModel msg;
  new({super.key, required this.msg});

  @override
  State<MessageScreen> createState() => _MessageScreenState();
}

class _MessageScreenState extends State<MessageScreen> {
  TextEditingController msg_controller = TextEditingController();
  messageFrom _from = .me;
  void send_msg() {
    final now = DateTime.now();
    final hour = (now.hour % 12 == 0 ? 12 : now.hour % 12).toString().padLeft(
      2,
      '0',
    );
    final minute = now.minute.toString().padLeft(2, '0');
    final period = now.hour >= 12 ? 'PM' : 'AM';

    final time = '$hour:$minute $period';

    MessagesInChats.mustafa_message_chat.add(
      MessageModel(
        content: msg_controller.text,
        time: time,
        type: MessageType.Text,
        seen: .Showed,
        from: _from,
      ),
    );
    setState(() {
      msg_controller.clear();
    });
  }

  @override
  void dispose() {
    msg_controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(
            Icons.arrow_back_ios,
            color: Theme.of(context).brightness == .dark
                ? K_White_Input_Color
                : K_Grey_Color,
          ),
        ),
        actions: [
          Image.asset(
            ConstantIcons.More_Icon,
            width: 30,
            color: Theme.of(context).brightness == .dark
                ? K_White_Input_Color
                : K_Grey_Color,
          ),
          Gap(20),
        ],
        title: Row(
          children: [
            CircleAvatar(radius: 25, child: Image.asset(widget.msg.imgSrc)),
            Gap(10),
            Column(
              children: [
                Text(
                  widget.msg.name,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.spaceGrotesk(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).brightness == .dark
                        ? K_White_Input_Color
                        : K_Grey_Color,
                  ),
                ),
                Text(
                  "typing ...",
                  style: GoogleFonts.spaceGrotesk(
                    fontWeight: FontWeight.w200,
                    color: Theme.of(context).brightness == .dark
                        ? K_White_Input_Color
                        : K_Grey_Color,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ],
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Gap(20),
            Expanded(
              child: SafeArea(
                child: Center(
                  child: Stack(
                    children: [
                      // chats
                      ListView.builder(
                        padding: const EdgeInsets.only(bottom: 100),
                        itemCount: MessagesInChats.mustafa_message_chat.length,
                        itemBuilder: (context, index) {
                          MessageModel element =
                              MessagesInChats.mustafa_message_chat[index];
                          return Align(
                            alignment: (element.from == .friend)
                                ? Alignment.centerLeft
                                : Alignment.centerRight,
                            child: Column(
                              crossAxisAlignment: (element.from == .me)
                                  ? CrossAxisAlignment.end
                                  : CrossAxisAlignment.start,
                              children: [
                                Container(
                                  padding: EdgeInsets.all(10),
                                  margin: EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 8,
                                  ),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(30),

                                    color: (element.from == .friend)
                                        ? Theme.of(context).brightness == .dark
                                              ? K_Grey_Color
                                              : K_White_Input_Color
                                        : Theme.of(context).brightness == .dark
                                        ? K_White_Input_Color
                                        : K_Grey_Color,
                                  ),
                                  child: (element.type == .Text)
                                      ? Text(
                                          element.content.toString(),
                                          style: GoogleFonts.spaceGrotesk(
                                            color: (element.from == .me)
                                                ? Theme.of(context)
                                                              .brightness ==
                                                          .dark
                                                      ? K_Grey_Color
                                                      : K_White_Input_Color
                                                : Theme.of(context)
                                                          .brightness ==
                                                      .dark
                                                ? K_White_Input_Color
                                                : K_Grey_Color,
                                          ),
                                        )
                                      : (element.type == .Photo ||
                                            element.type == .Video)
                                      ? Image.asset(
                                          fit: BoxFit.cover,
                                          element.content.toString(),
                                          width: 100,
                                        )
                                      : VoiceChatWidget(),
                                ),
                                Gap(5),
                                Text(
                                  element.time.toString(),
                                  style: GoogleFonts.spaceGrotesk(
                                    fontWeight: FontWeight.w200,
                                    color: Theme.of(context).brightness == .dark
                                        ? K_White_Input_Color
                                        : K_Grey_Color,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                      // send box
                      Positioned(
                        bottom: 10,
                        left: 0,
                        right: 0,
                        child: Container(
                          margin: EdgeInsets.symmetric(horizontal: 20),
                          padding: EdgeInsets.symmetric(horizontal: 20),
                          width: double.infinity,
                          height: 60,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(50),
                            color: Theme.of(context).brightness == .dark
                                ? K_Grey_Color
                                : K_White_Input_Color,
                          ),
                          child: Row(
                            mainAxisAlignment: .spaceBetween,
                            children: [
                              Expanded(
                                child: TextFormField(
                                  controller: msg_controller,
                                  onChanged: (value) {
                                    setState(() {
                                      msg_controller.text = value;
                                    });
                                  },
                                  decoration: InputDecoration(
                                    hintText: "Type here...",
                                    hintStyle: GoogleFonts.spaceGrotesk(),
                                    border: InputBorder.none,
                                  ),
                                ),
                              ),
                              Row(
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        _from = .me;
                                      });
                                    },
                                    child: Image.asset(
                                      ConstantIcons.Gallery_Icon,
                                      width: 30,
                                    ),
                                  ),
                                  Gap(10),
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        _from = .friend;
                                      });
                                    },
                                    child: Image.asset(
                                      ConstantIcons.Emoji_Icon,
                                      width: 30,
                                    ),
                                  ),
                                  Gap(10),
                                  (msg_controller.text.isNotEmpty)
                                      ? IconButton(
                                          onPressed: send_msg,
                                          icon: Icon(Icons.send),
                                        )
                                      : SizedBox.shrink(),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
