// lib/screens/quiz_screen.dart
import 'package:flutter/material.dart';
import '../data/questions.dart';
import 'result_screen.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _QuizScreenState createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int currentIndex = 0;
  int score = 0;
  int? selectedIndex;

  void answerQuestion(int index) {
    setState(() {
      selectedIndex = index;
      if (index == questions[currentIndex].correctIndex) {
        score++;
      }
    });

    // Passer à la question suivante après 500ms
    Future.delayed(const Duration(milliseconds: 500), () {
      if (currentIndex + 1 < questions.length) {
        setState(() {
          currentIndex++;
          selectedIndex = null; // reset sélection
        });
      } else {
        Navigator.pushReplacement(
          // ignore: use_build_context_synchronously
          context,
          MaterialPageRoute(
            builder: (_) => ResultScreen(score: score, total: questions.length),
          ),
        );
      }
    });
  }

  Color getButtonColor(int index) {
    if (selectedIndex == null) return Colors.blue;
    if (index == questions[currentIndex].correctIndex) return Colors.green;
    if (index == selectedIndex) return Colors.red;
    return Colors.blue;
  }

  @override
  Widget build(BuildContext context) {
    final currentQuestion = questions[currentIndex];

    return Scaffold(
      appBar: AppBar(title: const Text('Quiz App')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              currentQuestion.questionText,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ...currentQuestion.options.asMap().entries.map((entry) {
              int idx = entry.key;
              String option = entry.value;
              return Container(
                width: double.infinity,
                margin: const EdgeInsets.symmetric(vertical: 5),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: getButtonColor(idx),
                    padding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                  onPressed: selectedIndex == null ? () => answerQuestion(idx) : null,
                  child: Text(option, style: const TextStyle(fontSize: 18)),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
