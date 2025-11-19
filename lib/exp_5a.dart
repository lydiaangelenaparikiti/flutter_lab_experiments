// Experiment 5A: TextField (User Input)
// -------------------------------------
// This experiment demonstrates how to take input from the user
// using a TextField and display it on the screen.

import 'package:flutter/material.dart';

class Exp5A extends StatefulWidget {
  const Exp5A({super.key});

  @override
  State<Exp5A> createState() => _Exp5AState();
}

class _Exp5AState extends State<Exp5A> {
  TextEditingController nameController = TextEditingController();
  String enteredName = "";

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text("Experiment 5A - TextField")),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // TEXTFIELD
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: "Enter your name",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 20),

              // BUTTON
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    enteredName = nameController.text;
                  });
                },
                child: const Text("Submit"),
              ),

              const SizedBox(height: 20),

              // OUTPUT TEXT
              Text(
                "You entered: $enteredName",
                style: const TextStyle(fontSize: 22),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
