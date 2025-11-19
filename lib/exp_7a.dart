import 'package:flutter/material.dart';

// Experiment 7A: Display Image from Assets

class Exp7A extends StatelessWidget {
  const Exp7A({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text("Experiment 7A - Asset Image")),
        body: Center(
          child: Image.asset(
            "assets/flutter_logo.png",
            width: 200,
          ),
        ),
      ),
    );
  }
}
