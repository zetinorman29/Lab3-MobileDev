import 'package:flutter/material.dart';

//To do: Make the widget into stateful qidget
class Quiz extends StatelessWidget {
    const Quiz({super.key});

    @override
    Widget build(BuildContext context) {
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

                    //To do: Seperate this section into its own widget
                    child: Center(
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
                                  onPressed: () {},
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
                    ),
                ),
            ),
        );
    }
}