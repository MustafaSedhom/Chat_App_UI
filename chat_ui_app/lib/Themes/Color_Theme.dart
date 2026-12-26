import 'package:chat_ui_app/Themes/Const_Colors.dart';
import 'package:material_ui/material_ui.dart';

// Build Custom Light Theme
ThemeData Custom_Light_Theme() {
  return ThemeData.light(useMaterial3: true).copyWith(
    scaffoldBackgroundColor: K_Main_Background_Light_Color,

    colorScheme:
        ColorScheme.fromSeed(
          seedColor: K_Main_Blue_Color,
          brightness: Brightness.light,
        ).copyWith(
          primary: K_Main_Blue_Color,
          secondary: K_Secondary_Grey_Color,
          error: K_Red_Label_Color,
          surface: K_White_Input_Color,
        ),

    // // AppBar
    // appBarTheme: const AppBarTheme(
    //   backgroundColor: K_Main_Background_Light_Color,
    //   foregroundColor: K_Grey_Color,
    //   elevation: 0,
    //   centerTitle: true,
    // ),

    // // Text
    // textTheme: const TextTheme(
    //   headlineLarge: TextStyle(
    //     color: K_Grey_Color,
    //     fontSize: 32,
    //     fontWeight: FontWeight.bold,
    //   ),
    //   headlineMedium: TextStyle(
    //     color: K_Dark_Label_Color,
    //     fontSize: 26,
    //     fontWeight: FontWeight.bold,
    //   ),
    //   titleLarge: TextStyle(
    //     color: K_Dark_Label_Color,
    //     fontSize: 22,
    //     fontWeight: FontWeight.w600,
    //   ),
    //   bodyLarge: TextStyle(color: K_Dark_Label_Color, fontSize: 16),
    //   bodyMedium: TextStyle(color: K_Grey_Label_Color, fontSize: 14),
    // ),
  );
}

// Build Custom Dark Theme
ThemeData Custom_Dark_Theme() {
  return ThemeData.dark(useMaterial3: true).copyWith(
    scaffoldBackgroundColor: K_Main_Background_Dark_Color,

    colorScheme:
        ColorScheme.fromSeed(
          seedColor: K_Main_Blue_Color,
          brightness: Brightness.dark,
        ).copyWith(
          primary: K_Main_Blue_Color,
          secondary: K_Secondary_Grey_Color,
          error: K_Red_Label_Color,
          surface: K_White_Input_Color,
        ),

    // // AppBar
    // appBarTheme: const AppBarTheme(
    //   backgroundColor: K_Main_Background_Light_Color,
    //   foregroundColor: K_Grey_Color,
    //   elevation: 0,
    //   centerTitle: true,
    // ),

    // // Text
    // textTheme: const TextTheme(
    //   headlineLarge: TextStyle(
    //     color: K_Grey_Color,
    //     fontSize: 32,
    //     fontWeight: FontWeight.bold,
    //   ),
    //   headlineMedium: TextStyle(
    //     color: K_Dark_Label_Color,
    //     fontSize: 26,
    //     fontWeight: FontWeight.bold,
    //   ),
    //   titleLarge: TextStyle(
    //     color: K_Dark_Label_Color,
    //     fontSize: 22,
    //     fontWeight: FontWeight.w600,
    //   ),
    //   bodyLarge: TextStyle(color: K_Dark_Label_Color, fontSize: 16),
    //   bodyMedium: TextStyle(color: K_Grey_Label_Color, fontSize: 14),
    // ),
  );
}
