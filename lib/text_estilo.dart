import 'package:flutter/material.dart';

class TextEstilo extends StatelessWidget{
  final String texto;
  const TextEstilo ( this.texto ,{super.key});
  @override
  Widget build(BuildContext context) {
    return Text(
      texto,
      style: TextStyle(
          color: Colors.yellow,
          fontSize: 48
        ),
    );
  }
}