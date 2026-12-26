import 'package:chat_ui_app/Constants/Constant_Icons.dart';
import 'package:chat_ui_app/Themes/Const_Colors.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

AppBar ChatsAppBarWidget(BuildContext context) {
  return AppBar(
    title: Text(
      "Chatx",
      style: GoogleFonts.allerta(
        fontWeight: FontWeight.bold,
        color: Theme.of(context).brightness == .dark
            ? K_White_Input_Color
            : K_Grey_Color,
      ),
    ),
    actions: [
      Image.asset(
        width: 30,
        ConstantIcons.Search_Icon,
        color: Theme.of(context).brightness == .dark
            ? K_White_Input_Color
            : K_Grey_Color,
      ),
      Gap(20),
      Image.asset(
        width: 30,
        ConstantIcons.Setting_Icon,
        color: Theme.of(context).brightness == .dark
            ? K_White_Input_Color
            : K_Grey_Color,
      ),
      Gap(20),
    ],
  );
}
