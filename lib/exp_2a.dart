// Experiment 2A: Basic Widgets (Text, Image, Container)
// ----------------------------------------------------
// This experiment demonstrates three basic Flutter widgets:
// 1. Text widget
// 2. Image widget
// 3. Container widget with styling

import 'package:flutter/material.dart';

class Exp2A extends StatelessWidget {
  const Exp2A({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text("Experiment 2A - Basic Widgets")),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // TEXT WIDGET
              const Text(
                "Hello Flutter!",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 20),

             // IMAGE WIDGET
Image.network(
  "https://upload.wikimedia.org/wikipedia/commons/1/17/Google-flutter-logo.png",
  width: 120,
),


              const SizedBox(height: 20),

              // CONTAINER WIDGET
              Container(
                padding: const EdgeInsets.all(12),
                color: Colors.blue,
                child: const Text(
                  "This is a Container Widget",
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
