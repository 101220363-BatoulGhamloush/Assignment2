import 'package:flutter/material.dart';
import 'package:personalitytest/models/Personality.dart';

class ResultScreen extends StatelessWidget {
  final Personality finalPersonality;
  final VoidCallback restartQuiz;

  const ResultScreen({
    super.key,
    required this.finalPersonality,
    required this.restartQuiz,
  });

  @override
  Widget build(BuildContext context) {
    
    final message = Personalities.messages[finalPersonality]!;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
          
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 30,
                color: const Color.fromARGB(255, 255, 255, 255),
              ),
            ),
            SizedBox(height: 40),
            ElevatedButton(
              onPressed: restartQuiz,
              child: Text(
                'Restart Quiz',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
