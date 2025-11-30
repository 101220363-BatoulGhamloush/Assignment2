import 'package:flutter/material.dart';
import 'package:personalitytest/data/Question.dart';
import 'package:personalitytest/models/Answer.dart';
import 'package:personalitytest/models/Personality.dart';
import 'package:personalitytest/screens/Result-Screen.dart';
import 'package:personalitytest/screens/Start_Screen.dart';
import 'package:personalitytest/screens/question_Screen.dart';

class PersonalityTest extends StatefulWidget {
  const PersonalityTest({super.key});

  @override
  State<PersonalityTest> createState() => _PersonalityTestState();
}

class _PersonalityTestState extends State<PersonalityTest> {
  Map<Personality, int> personalityScores = {
    Personality.Thinker: 0,
    Personality.Feeler: 0,
    Personality.Planner: 0,
    Personality.Adventurer: 0,
  };

  int questionindex = 0;
  Personality? finalPersonality;
  String activeScreen = 'start-screen';

  void chooseAnswer(Answer answer) {
    // Increment the personality score
    personalityScores[answer.personality] =
        personalityScores[answer.personality]! + 1;

    nextQuestion();
  }

  void nextQuestion() {
    if (questionindex < questions.length - 1) {
      setState(() {
        questionindex++;
      });
    } else {
      finalPersonality = getFinalPersonality();
      setState(() {
        activeScreen = 'result-screen';
      });
    }
  }

  Personality getFinalPersonality() {
    Personality best = Personality.Thinker;
    int highest = -1;

    personalityScores.forEach((personality, score) {
      if (score > highest) {
        highest = score;
        best = personality;
      }
    });

    return best;
  }

  void switchScreen() {
    setState(() {
      activeScreen = 'question-screen';
    });
  }

  void restartQuiz() {
    setState(() {
      activeScreen = 'start-screen';
      questionindex = 0;
      personalityScores = {
        Personality.Thinker: 0,
        Personality.Feeler: 0,
        Personality.Planner: 0,
        Personality.Adventurer: 0,
      };
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget screenWidget;

    if (activeScreen == 'start-screen') {
      screenWidget = Start_Screen(switchScreen);
    } else if (activeScreen == 'question-screen') {
      
      screenWidget = QuestionScreen(
        question: questions[questionindex],
        onSelectedAnswer: chooseAnswer,
      );
    } else {
      screenWidget = ResultScreen(
        finalPersonality: finalPersonality!,
        restartQuiz: restartQuiz,
      );
    }

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(255, 37, 30, 106),
              Color.fromARGB(255, 76, 72, 114),
            ],
          ),
        ),
        child: screenWidget,
      ),
    );
  }
}
