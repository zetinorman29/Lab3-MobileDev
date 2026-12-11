import 'package:flutter/material.dart';

class StartScreen extends StatelessWidget {
  const StartScreen(this.startQuiz,{super.key});

  final void Function() startQuiz;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset('assets/image/quiz-logo.png',
        width: 300,
        ),

      const SizedBox(height: 20),

      //Quiz App Title
      const Text (
         "Flutter Quiz App",
          style: TextStyle(
          color: Colors.black, 
          fontSize: 30,
          fontWeight: FontWeight.bold
          ),
          ),

      const SizedBox(height: 20),

      //Button to start the quiz
      OutlinedButton.icon(
        onPressed: () {startQuiz(); },
        style: OutlinedButton.styleFrom(
        foregroundColor: const Color.fromARGB(255, 88, 33, 98),
        side: const BorderSide(
        width:2, 
        color: Colors.red)
        ),
                                
      label: const Text("Start Quiz",
      style: TextStyle(color:Colors.black, fontSize: 20),
      ),
      icon: const Icon(Icons.arrow_right_alt),
          ),
        ],
      ),
    );
  }
}