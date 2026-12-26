import 'package:chat_ui_app/Constants/Constant_Images.dart';
import 'package:chat_ui_app/Screens/Chats/Chat_Screen.dart';
import 'package:chat_ui_app/Themes/Const_Colors.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class SplashScreen extends StatefulWidget {
  SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool is_moved = false;
  @override
  void initState() {
    super.initState();

    startSplashAnimation();
  }

  Future<void> startSplashAnimation() async {
    await Future.delayed(const Duration(seconds: 1));

    if (!mounted) return;

    setState(() => is_moved = true);

    // Wait for the animation to finish
    await Future.delayed(const Duration(seconds: 3));

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => ChatScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final logoHeight = MediaQuery.sizeOf(context).height / 5;

            return Stack(
              children: [
                AnimatedAlign(
                  alignment: is_moved ? Alignment.center : Alignment.topCenter,
                  duration: const Duration(seconds: 2),
                  curve: Curves.easeInOutCubic,
                  child: Image.asset(
                    ConstantImages.Logo_Image,
                    height: logoHeight,
                    width: MediaQuery.sizeOf(context).width / 3,
                  ),
                ),
                AnimatedPositioned(
                  duration: const Duration(seconds: 2),
                  curve: Curves.easeOutCubic,
                  top: constraints.maxHeight / 2 + logoHeight / 2 + 10,
                  left: is_moved ? 0 : -constraints.maxWidth,
                  width: constraints.maxWidth,
                  child: Text(
                    'Stay connected with Anonymity',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.spaceGrotesk(
                      color: K_Main_Blue_Color,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
