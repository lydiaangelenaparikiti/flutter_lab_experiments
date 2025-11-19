// Experiment 1B: Flutter & Dart Installation
// -----------------------------------------
// This experiment explains the steps required to install Flutter SDK
// and set up the environment. No actual UI logic is needed in the manual,
// but this file displays the explanation clearly on screen.

import 'package:flutter/material.dart';

class Exp1B extends StatelessWidget {
  const Exp1B({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text("Experiment 1B - Installation Steps")),
        body: const Padding(
          padding: EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Text(
              "Steps to Install Flutter & Dart:\n\n"
              "1. Download Flutter SDK from https://flutter.dev.\n"
              "2. Extract the ZIP file to C:/src/flutter.\n"
              "3. Add 'C:/src/flutter/bin' to the System PATH.\n"
              "4. Install VS Code or Android Studio (optional).\n"
              "5. Run 'flutter doctor' to verify installation.\n"
              "6. Install Flutter and Dart extensions in VS Code.\n\n"
              "This completes the environment setup required before "
              "creating Flutter apps.",
              style: TextStyle(fontSize: 18),
            ),
          ),
        ),
      ),
    );
  }
}
