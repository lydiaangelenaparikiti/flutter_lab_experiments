// Experiment 4B: GridView Example
// -------------------------------
// This experiment demonstrates how to display items in a grid format
// using GridView.count in Flutter.

import 'package:flutter/material.dart';

class Exp4B extends StatelessWidget {
  const Exp4B({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text("Experiment 4B - GridView")),
        body: Padding(
          padding: const EdgeInsets.all(10),
          child: GridView.count(
            crossAxisCount: 2,        // 2 items per row
            crossAxisSpacing: 10,     // space between columns
            mainAxisSpacing: 10,      // space between rows
            children: List.generate(6, (index) {
              return Container(
                decoration: BoxDecoration(
                  color: Colors.blue.shade300,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    "Item ${index + 1}",
                    style: const TextStyle(fontSize: 20, color: Colors.white),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
