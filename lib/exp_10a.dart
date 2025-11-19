// Experiment 10A: Simple Calculator
// ---------------------------------
// This experiment demonstrates a basic calculator using
// TextField inputs and buttons to perform arithmetic operations.

import 'package:flutter/material.dart';

class Exp10A extends StatefulWidget {
  const Exp10A({super.key});

  @override
  State<Exp10A> createState() => _Exp10AState();
}

class _Exp10AState extends State<Exp10A> {
  TextEditingController num1Controller = TextEditingController();
  TextEditingController num2Controller = TextEditingController();
  double result = 0;

  void calculate(String operation) {
    double n1 = double.tryParse(num1Controller.text) ?? 0;
    double n2 = double.tryParse(num2Controller.text) ?? 0;

    setState(() {
      if (operation == "+") {
        result = n1 + n2;
      } else if (operation == "-") {
        result = n1 - n2;
      } else if (operation == "*") {
        result = n1 * n2;
      } else if (operation == "/") {
        result = n2 != 0 ? n1 / n2 : 0;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text("Experiment 10A - Simple Calculator")),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              TextField(
                controller: num1Controller,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Enter first number",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 15),

              TextField(
                controller: num2Controller,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Enter second number",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: () => calculate("+"),
                    child: const Text("+"),
                  ),
                  ElevatedButton(
                    onPressed: () => calculate("-"),
                    child: const Text("-"),
                  ),
                  ElevatedButton(
                    onPressed: () => calculate("*"),
                    child: const Text("*"),
                  ),
                  ElevatedButton(
                    onPressed: () => calculate("/"),
                    child: const Text("/"),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              Text(
                "Result: $result",
                style: const TextStyle(fontSize: 26),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
