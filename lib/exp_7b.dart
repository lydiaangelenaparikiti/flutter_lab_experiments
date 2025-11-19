// Experiment 7B: Network Image with Placeholder
// ---------------------------------------------
// This experiment demonstrates loading an image from the internet
// and showing a placeholder while it loads.

import 'package:flutter/material.dart';

class Exp7B extends StatelessWidget {
  const Exp7B({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text("Experiment 7B - Network Image")),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "Network Image (with placeholder)",
                style: TextStyle(fontSize: 22),
              ),

              const SizedBox(height: 20),

              // NETWORK IMAGE WITH PLACEHOLDER
              Image.network(
                "https://picsum.photos/300/200",
                width: 300,
                height: 200,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return const CircularProgressIndicator();
                },
                errorBuilder: (context, error, stackTrace) {
                  return const Text("Error loading image");
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
