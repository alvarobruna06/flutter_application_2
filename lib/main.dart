import 'package:flutter_application_2/config/theme/app_theme.dart';
import 'package:flutter_application_2/presentation/screens/chat/chat_screen.dart';
import 'package:material_ui/material_ui.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: AppTheme(selectedColor: 4).themeData(),
      debugShowCheckedModeBanner: false,
      title: 'Material App',
      home: ChatScreen()
      );
  }
}