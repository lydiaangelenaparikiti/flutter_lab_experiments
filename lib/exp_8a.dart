// Experiment 8A: Card & ListTile
// -------------------------------
// This experiment demonstrates how to use Card and ListTile widgets
// to create clean, material-design styled list items.

import 'package:flutter/material.dart';

class Exp8A extends StatelessWidget {
  const Exp8A({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text("Experiment 8A - Card & ListTile")),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: const ListTile(
                leading: Icon(Icons.person, size: 40, color: Colors.blue),
                title: Text("Lydia Angelena", style: TextStyle(fontSize: 20)),
                subtitle: Text("Student - CSE"),
                trailing: Icon(Icons.arrow_forward_ios),
              ),
            ),

            const SizedBox(height: 20),

            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: const ListTile(
                leading: Icon(Icons.email, size: 40, color: Colors.red),
                title: Text("Email"),
                subtitle: Text("example@gmail.com"),
                trailing: Icon(Icons.arrow_forward_ios),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
