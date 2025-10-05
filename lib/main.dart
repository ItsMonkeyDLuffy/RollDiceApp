import 'package:flutter/material.dart';
import 'package:secondapp/gradient_container.dart';

void main() {
  runApp(
    const MaterialApp(
      home: Scaffold(
        // backgroundColor: Colors.deepPurple,
        body: // GradientContainer.purple(), /* this is to use the another constructor fnk that we created */
        GradientContainer(
          Color.fromARGB(255, 39, 5, 97),
          Color.fromARGB(255, 75, 10, 128),
        ),
      ),
    ),
  );
}
