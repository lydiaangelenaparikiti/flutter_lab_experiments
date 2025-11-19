// Experiment 2B: Row & Column Layouts
// -----------------------------------
// This experiment demonstrates the use of Row and Column widgets
// with different alignment properties in Flutter.

import 'package:flutter/material.dart';

class Exp2B extends StatelessWidget {
  const Exp2B({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text("Experiment 2B - Row & Column")),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // ROW WIDGET
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: const [
                  Icon(Icons.star, color: Colors.blue, size: 40),
                  Icon(Icons.favorite, color: Colors.red, size: 40),
                  Icon(Icons.thumb_up, color: Colors.green, size: 40),
                ],
              ),

              SizedBox(height: 40),

              // COLUMN WIDGET
              Column(
                children: const [
                  Text("First Item", style: TextStyle(fontSize: 20)),
                  SizedBox(height: 10),
                  Text("Second Item", style: TextStyle(fontSize: 20)),
                  SizedBox(height: 10),
                  Text("Third Item", style: TextStyle(fontSize: 20)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
