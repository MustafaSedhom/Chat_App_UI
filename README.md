# ChatX — Flutter Chat UI

A Flutter chat interface prototype featuring an animated splash screen, a conversation list, and a message view. The app uses local sample data to demonstrate the UI.

## Features

- Animated splash screen with a sliding tagline and logo transition
- Conversation list with avatars, message previews, timestamps, and unread badges
- Messages/Groups tab selector
- Chat view with left/right message bubbles and timestamps
- Text composer that adds messages to the local in-memory list
- UI support for text, photo, video, and voice message types
- Custom light and dark themes, Google Fonts, and bundled image/icon assets

The app is a UI prototype. The tab selector currently changes the selected tab while the chat list uses the same sample data. Messages are held in memory, and no real-time messaging backend is connected. Video playback and media picking are not implemented in the current screens.

## Project layout

```text
UI_Chat_App/
├── chat_ui_app/              Flutter project
│   ├── lib/
│   │   ├── Assets/          Images and icons
│   │   ├── Constants/       Asset paths
│   │   ├── Local_Data_Base/ Sample chats and messages
│   │   ├── Models/          Chat and message models
│   │   ├── Screens/         Splash, chat list, and message screens
│   │   ├── Themes/          Colors and themes
│   │   ├── widgets/         Reusable UI components
│   │   └── main.dart        App entry point
│   └── pubspec.yaml        Dependencies and asset registration
└── Figma_Desgin/             Figma design file
```

## Getting started

Install Flutter and make sure the Dart SDK satisfies the constraint in `chat_ui_app/pubspec.yaml` (currently `^3.14.0`). For Android, configure the Android SDK and an emulator or connect a device.

From the repository root, run

```bash
cd chat_ui_app
flutter pub get
flutter run
```

To check the environment, run `flutter doctor`.

## Build an Android APK

From `chat_ui_app/`, run

```bash
flutter build apk --release
```

The APK is generated at `build/app/outputs/flutter-apk/app-release.apk`.

## Customize

- Edit `lib/Local_Data_Base/last_chats.dart` and `messages_in_chats.dart` to change the sample conversations.
- Edit `lib/Themes/Const_Colors.dart` and `Color_Theme.dart` to change the palette and themes.
- The app currently selects dark mode in `lib/Screens_Settings.dart`. Change `themeMode` there to `ThemeMode.light` or `ThemeMode.system` to use another mode.
- Asset folders are registered in `pubspec.yaml`.

## Main dependencies

Flutter, `material_ui`, `google_fonts`, `gap`, and `cupertino_icons`.
