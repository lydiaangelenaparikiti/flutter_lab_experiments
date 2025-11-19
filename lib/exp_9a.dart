// Experiment 9A: Bottom Navigation Bar
// ------------------------------------
// This experiment demonstrates switching between screens
// using a BottomNavigationBar inside a StatefulWidget.

import 'package:flutter/material.dart';

class Exp9A extends StatefulWidget {
  const Exp9A({super.key});

  @override
  State<Exp9A> createState() => _Exp9AState();
}

class _Exp9AState extends State<Exp9A> {
  int selectedIndex = 0;

  // screens to show on tap
  final List<Widget> screens = const [
    Center(child: Text("Home Screen", style: TextStyle(fontSize: 24))),
    Center(child: Text("Search Screen", style: TextStyle(fontSize: 24))),
    Center(child: Text("Profile Screen", style: TextStyle(fontSize: 24))),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text("Experiment 9A - Bottom Navigation")),

        body: screens[selectedIndex],

        bottomNavigationBar: BottomNavigationBar(
          currentIndex: selectedIndex,
          onTap: (index) {
            setState(() {
              selectedIndex = index;
            });
          },

          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.search),
              label: "Search",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: "Profile",
            ),
          ],
        ),
      ),
    );
  }
}
