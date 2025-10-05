import 'dart:math';
import 'package:flutter/material.dart';

final randomizer = Random();

class DiceRoller extends StatefulWidget {
  const DiceRoller({super.key});

  @override
  State<DiceRoller> createState() {
    return _DiceRollerState();
  }
}

class _DiceRollerState extends State<DiceRoller> {
  var currentDiceRoll = 1;

  void rollDice() {
    setState(() {
      currentDiceRoll = randomizer.nextInt(6) + 1;
    });
  }

  @override
  Widget build(context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          "ROLL DICE APP",
          style: TextStyle(
            color: const Color.fromARGB(255, 130, 175, 207),
            fontSize: 45,
            fontWeight: FontWeight.bold,
          ),
        ),
        const Padding(padding: EdgeInsetsGeometry.only(top: 80)),
        Image.asset("assets/images/dice-$currentDiceRoll.png", width: 200),
        const SizedBox(height: 20), // padding can also be used like below
        // const Padding(padding: EdgeInsetsGeometry.only(top: 20)),
        ElevatedButton(
          onPressed: rollDice,
          /* onPressed can also be given value using anonymous fnk on the spot insted of rollDice fnk i.e () {fnk code} */
          style: ElevatedButton.styleFrom(
            padding: EdgeInsets.all(15),
            foregroundColor: Colors.black,
            textStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
          ),
          child: Text("Roll Dice"),
        ),
        // OutlinedButton(onPressed: onPressed, child: child), // more kind of buttons
        // TextButton(onPressed: onPressed, child: child),
      ],
    );
  }
}
