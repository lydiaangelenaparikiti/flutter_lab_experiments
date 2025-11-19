// Experiment 3A: Buttons (ElevatedButton, TextButton, IconButton)
// --------------------------------------------------------------
// This experiment demonstrates three different button widgets
// with simple actions.

import 'package:flutter/material.dart';

class Exp3A extends StatelessWidget {
  const Exp3A({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text("Experiment 3A - Buttons")),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Elevated Button
              ElevatedButton(
                onPressed: () {},
                child: const Text("Elevated Button"),
              ),
              const SizedBox(height: 20),

              // Text Button
              TextButton(
                onPressed: () {},
                child: const Text("Text Button"),
              ),
              const SizedBox(height: 20),

              // Icon Button
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.thumb_up, size: 30),
                color: Colors.blue,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

