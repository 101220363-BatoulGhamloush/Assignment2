import 'package:flutter/material.dart';

class Answerbutton extends StatelessWidget {
  final String Answertext;
  final void Function() onTap;
  const Answerbutton({
    super.key,
    required this.Answertext,
    required this.onTap
    });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
    onPressed: onTap,
    child:Text(Answertext,
      textAlign: TextAlign.center,)
      );
  }
}