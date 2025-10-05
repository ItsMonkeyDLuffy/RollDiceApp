import 'package:flutter/material.dart';

class TextLayer extends StatelessWidget {
  const TextLayer(this.text, {super.key}); // : outputText = text --> this.text

  final String text; // this is the outputText

  @override
  Widget build(context) {
    return Text(
      text,
      style: const TextStyle(color: Colors.white, fontSize: 28),
    );
  }
}
