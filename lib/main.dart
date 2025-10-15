import 'package:flutter/material.dart';
import 'screens/quiz_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // supprime le bandeau "Debug"
      title: 'Quiz Flutter',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: QuizScreen(), // <-- lancement direct du quiz
    );
  }
}
