// lib/main.dart
import 'package:flutter/material.dart';
import 'screens/main_menu_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const TagQuestApp());
}

class TagQuestApp extends StatelessWidget {
  const TagQuestApp({super.key});

  @override
  Widget build(BuildContext context) {
    const gold = Color(0xFFE5B65C);
    return MaterialApp(
      title: 'TAG QUEST',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF101827),
        colorScheme: ColorScheme.fromSeed(
          seedColor: gold,
          brightness: Brightness.dark,
        ),
        fontFamily: 'Georgia',
      ),
      home: const MainMenuScreen(),
    );
  }
}