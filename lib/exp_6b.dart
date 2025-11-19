// Experiment 6B: Passing Data Between Screens
// -------------------------------------------
// This experiment demonstrates how to pass data from one screen
// to another using Navigator.push and constructor parameters.

import 'package:flutter/material.dart';

class Exp6B extends StatelessWidget {
  const Exp6B({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const FirstScreen(),
    );
  }
}

class FirstScreen extends StatelessWidget {
  const FirstScreen({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController controller = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text("First Screen")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // TEXTFIELD FOR INPUT
            TextField(
              controller: controller,
              decoration: const InputDecoration(
                labelText: "Enter your name",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            // BUTTON TO SEND DATA
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        SecondScreen(name: controller.text),
                  ),
                );
              },
              child: const Text("Send to Next Screen"),
            ),
          ],
        ),
      ),
    );
  }
}

class SecondScreen extends StatelessWidget {
  final String name;

  const SecondScreen({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Second Screen")),
      body: Center(
        child: Text(
          "Hello, $name!",
          style: const TextStyle(fontSize: 28),
        ),
      ),
    );
  }
}
