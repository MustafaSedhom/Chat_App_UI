import 'package:chat_ui_app/Constants/Constant_Icons.dart';
import 'package:chat_ui_app/Local_Data_Base/messages_in_chats.dart';
import 'package:chat_ui_app/Models/Chat_Model.dart';
import 'package:chat_ui_app/Models/Message_Model.dart';
import 'package:chat_ui_app/Screens/Message/voice_chat_widget.dart';
import 'package:chat_ui_app/Themes/Const_Colors.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class MessageScreen extends StatelessWidget {
  final ChatModel msg;
  const new({super.key, required this.msg});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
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
            CircleAvatar(child: Image.asset(msg.imgSrc), radius: 25),
            Gap(10),
            Column(
              children: [
                Text(
                  msg.name,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.bold),
                ),
                Text(
                  "typing ...",
                  style: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.w200),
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
                          padding: EdgeInsets.symmetric(horizontal: 10),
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
                              Text(
                                "Type here ...",
                                style: GoogleFonts.spaceGrotesk(),
                              ),
                              Row(
                                children: [
                                  Image.asset(
                                    ConstantIcons.Gallery_Icon,
                                    width: 30,
                                  ),
                                  Gap(10),
                                  Image.asset(
                                    ConstantIcons.Emoji_Icon,
                                    width: 30,
                                  ),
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
