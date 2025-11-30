import 'package:flutter/material.dart';
import 'package:personalitytest/Widget/AnswerButton.dart';
import 'package:personalitytest/models/Answer.dart';
import 'package:personalitytest/models/Question.dart';

class QuestionScreen extends StatelessWidget {
  const QuestionScreen({
    required this.onSelectedAnswer,
    required this.question,
    super.key});
 
  final void Function(Answer answer) onSelectedAnswer;
 
  final Questions question;

  @override
  Widget build(BuildContext context) {
     return Container(
      padding: EdgeInsets.all(40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 5,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
           Text(
            question.text, 
            style: TextStyle(
              fontSize: 30,
              color: Colors.white
            ),
            textAlign: TextAlign.center,
            ),
          ...question.answers.map((answer){
            return Answerbutton(
              Answertext:answer.text,
              onTap:(){
                onSelectedAnswer(answer);
                },
            );
          })
      ])
   );
  }
}