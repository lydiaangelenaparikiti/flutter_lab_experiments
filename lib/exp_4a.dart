// Experiment 4A: ListView Example
// -------------------------------
// This experiment demonstrates how to display a scrollable list
// using ListView widget in Flutter.

import 'package:flutter/material.dart';

class Exp4A extends StatelessWidget {
  const Exp4A({super.key});

  @override
  Widget build(BuildContext context) {
    // Sample list of strings
    List<String> items = [
      "Item 1",
      "Item 2",
      "Item 3",
      "Item 4",
      "Item 5",
      "Item 6",
      "Item 7",
      "Item 8",
      "Item 9",
      "Item 10",
    ];

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text("Experiment 4A - ListView")),
        body: ListView.builder(
          itemCount: items.length,
          itemBuilder: (context, index) {
            return ListTile(
              leading: const Icon(Icons.label, color: Colors.blue),
              title: Text(items[index], style: const TextStyle(fontSize: 20)),
            );
          },
        ),
      ),
    );
  }
}
