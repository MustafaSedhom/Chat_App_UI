import 'package:google_fonts/google_fonts.dart';
import 'package:chat_ui_app/Themes/Const_Colors.dart';
import 'package:material_ui/material_ui.dart';

enum ShowChat { Messages, Groups }

class ChatSwitcher extends StatelessWidget {
  final ShowChat isSelected;
  final ValueChanged<ShowChat> onChanged;

  const ChatSwitcher({
    super.key,
    required this.isSelected,
    required this.onChanged,
  });

  Widget buildTab(String title, ShowChat value) {
    final selected = isSelected == value;

    return Expanded(
      child: GestureDetector(
        onTap: () => onChanged(value),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: selected ? K_Grey_Color : Colors.transparent,
            borderRadius: BorderRadius.circular(50),
          ),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: GoogleFonts.spaceGrotesk(
              fontWeight: FontWeight.bold,
              fontSize: 20,
              color: selected ? K_White_Input_Color : K_Dark_Label_Color,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(30),
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: K_UnSelected_Color,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        children: [
          buildTab('Messages', ShowChat.Messages),
          buildTab('Groups', ShowChat.Groups),
        ],
      ),
    );
  }
}
