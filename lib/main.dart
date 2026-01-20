import 'package:flutter/material.dart';
import 'screens/main_menu.dart';

void main() {
  runApp(const GuessTheMovieMojiApp());
}

class GuessTheMovieMojiApp extends StatelessWidget {
  const GuessTheMovieMojiApp({super.key});

  // This widget is the root of my application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Guess The Moviemoji!',
      theme: ThemeData(
        // This is the theme of my application.
        primarySwatch: Colors.deepPurple,
        fontFamily: 'Poppins',
        scaffoldBackgroundColor: Colors.deepPurple.shade50,

      ),
      home: const MainMenuScreen(),
      // Main Menu screen of the App
    );
  }
}
