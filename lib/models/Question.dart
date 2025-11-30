import 'package:personalitytest/models/Answer.dart';

class Questions {
  final String text;
  final List<Answer> answers;
  const Questions({required this.text, required this.answers});
}