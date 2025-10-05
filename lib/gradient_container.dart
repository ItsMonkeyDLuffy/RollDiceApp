import 'package:flutter/material.dart';
import 'package:secondapp/dice_roller.dart';

const startAlignment = Alignment.topLeft;
const endAlignment = Alignment.bottomRight;

// 1st way of making gradient_container class constructor
/* stateless(when no change inside) and statefull(when there would be change inside) widgets*/
class GradientContainer extends StatelessWidget {
  const GradientContainer(
    this.color1,
    this.color2, {
    super.key,
  }); // here we took exactly 2 args for color insted of a list of args

  // // here we created one more constructor function in our own widget i.e we can create multiple constructor fnks to the same class
  // const GradientContainer.purple({super.key})
  //   : color1 = Colors.deepPurple,
  //     color2 = Colors.indigo;

  final Color color1;
  final Color color2;

  @override
  Widget build(context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color1, color2],
          begin: startAlignment,
          end: endAlignment,
        ),
      ),
      child: Center(child: DiceRoller()),
    );
  }
}

// // 2nd way of making gradient_container class (if using this change also change main.dart file)
// class GradientContainer extends StatelessWidget {
//   const GradientContainer(
//     this.color, {
//     super.key,
//   }); // could have also used as named args instead of positional args like this --> required this.color inside the {}

//   final List<Color> color;

//   @override
//   Widget build(context) {
//     return Container(
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           colors: color,
//           begin: startAlignment,
//           end: endAlignment,
//         ),
//       ),
//       child: Center(child: Image.asset("assets/images/dice-1.png", width: 200)),
//     );
//   }
// }
