// Experiment 3B: Stateful Widget (Counter App)
// -------------------------------------------
// This experiment demonstrates how StatefulWidget works in Flutter.
// The counter value is updated using setState().

import 'package:flutter/material.dart';

class Exp3B extends StatefulWidget {
  const Exp3B({super.key});

  @override
  State<Exp3B> createState() => _Exp3BState();
}

class _Exp3BState extends State<Exp3B> {
  int count = 0;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text("Experiment 3B - Stateful Widget")),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Count: $count",
                style: const TextStyle(fontSize: 26),
              ),
              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {
                  setState(() {
                    count++; // increases count
                  });
                },
                child: const Text("Increase Counter"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
