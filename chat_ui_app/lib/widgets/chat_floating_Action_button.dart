import 'package:chat_ui_app/Constants/Constant_Icons.dart';
import 'package:chat_ui_app/Themes/Const_Colors.dart';
import 'package:material_ui/material_ui.dart';

class ChatFloatingActionButton extends StatelessWidget {
  const new({super.key, required this.press});
  final VoidCallback press;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: press,
      child: Container(
        padding: EdgeInsets.all(18),
        margin: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Theme.of(context).brightness == .dark
              ? K_White_Input_Color
              : K_Grey_Color,
          shape: BoxShape.circle,
        ),
        child: Image.asset(
          ConstantIcons.Message_Icon,
          width: 35,
          height: 35,
          color: Theme.of(context).brightness == .dark
              ? K_Grey_Color
              : K_White_Input_Color,
        ),
      ),
    );
  }
}
