// Experiment 1A: Simple Dart Program
// ---------------------------------
// This experiment prints a greeting message and performs a basic
// arithmetic operation using Dart. It demonstrates basic syntax,
// string interpolation, and variables in Dart.

import 'package:flutter/material.dart';

class Exp1A extends StatelessWidget {
  const Exp1A({super.key});

  @override
  Widget build(BuildContext context) {
    // Dart logic
    String message = "Hello Flutter!";
    int x = 5, y = 7;
    int sum = x + y;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text("Experiment 1A - Dart Basics")),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(message, style: const TextStyle(fontSize: 22)),
              const SizedBox(height: 15),
              Text("Sum of $x and $y = $sum",
                  style: const TextStyle(fontSize: 22)),
            ],
          ),
        ),
      ),
    );
  }
}
