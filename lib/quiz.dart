import 'package:flutter/material.dart';
import 'package:quiz_app/question_screen.dart';
import 'package:quiz_app/start_screen.dart';

//To do: Make the widget into stateful qidget
class Quiz extends StatefulWidget {
    const Quiz({super.key});

    @override
    State<Quiz> createState() {
      return _QuizState();
    } 
}

class _QuizState extends State<Quiz> {
  var activeScreen = 'start-screen';

  void switchScreen() {
    setState(() {
      activeScreen = 'question-screen';
    });
  }

  @override
    Widget build(BuildContext context) {
      Widget currentScreen = StartScreen(switchScreen);

      if (activeScreen == 'question-screen') {
        currentScreen = const QuestionScreen();
      }

        return MaterialApp(
            home: Scaffold(
                body: Container(
                    decoration: const BoxDecoration(
                        gradient: LinearGradient(
                            colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                        ),
                    ),
                    child: currentScreen, 
                ),
            ),
        );
    }
}