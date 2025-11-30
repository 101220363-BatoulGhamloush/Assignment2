import 'package:personalitytest/models/Answer.dart';
import 'package:personalitytest/models/Personality.dart';
import 'package:personalitytest/models/Question.dart';

final List<Questions> questions = [
  Questions(
    text: "How do you approach a difficult decision?",
    answers: [
      Answer(text: "Analyze all options logically", personality: Personality.Thinker),
      Answer(text: "Go with what feels right emotionally", personality: Personality.Feeler),
      Answer(text: "Make a checklist and plan it out", personality: Personality.Planner),
      Answer(text: "Take a leap and deal with results later", personality: Personality.Adventurer),
    ],
  ),

  Questions(
    text: "What describes your ideal weekend?",
    answers: [
      Answer(text: "Reading or researching something new", personality: Personality.Thinker),
      Answer(text: "Spending quality time with loved ones", personality: Personality.Feeler),
      Answer(text: "Planning tasks and organizing things", personality: Personality.Planner),
      Answer(text: "Trying a new adventure or experience", personality: Personality.Adventurer),
    ],
  ),

  Questions(
    text: "How do you solve problems?",
    answers: [
      Answer(text: "Break them down logically", personality: Personality.Thinker),
      Answer(text: "Consider how it affects people", personality: Personality.Feeler),
      Answer(text: "Create steps and follow a plan", personality: Personality.Planner),
      Answer(text: "Try different things until something works", personality: Personality.Adventurer),
    ],
  ),
];

 