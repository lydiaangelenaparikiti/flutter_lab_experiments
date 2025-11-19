// Experiment 8B: Alert Dialog (Fixed for Web)
// -------------------------------------------
// Using Builder() to get the correct context so the dialog shows properly.

import 'package:flutter/material.dart';

class Exp8B extends StatelessWidget {
  const Exp8B({super.key});

  void showMyDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Alert"),
          content: const Text("This is an Alert Dialog example."),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("OK"),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Cancel"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text("Experiment 8B - Alert Dialog")),
        
        // 🔥 FIX: use Builder() to get correct context
        body: Builder(
          builder: (context) {
            return Center(
              child: ElevatedButton(
                onPressed: () {
                  showMyDialog(context);
                },
                child: const Text("Show Alert Dialog"),
              ),
            );
          },
        ),
      ),
    );
  }
}
