import 'package:chat_ui_app/Screens/Splash/Splash_Screen.dart';
import 'package:chat_ui_app/Themes/color_Theme.dart';
import 'package:material_ui/material_ui.dart';

class ChatAPP extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: Custom_Light_Theme(),
      darkTheme: Custom_Dark_Theme(),
      // themeMode: ThemeMode.dark,
      themeMode: ThemeMode.light,
      home: SplashScreen(),
    );
  }
}
