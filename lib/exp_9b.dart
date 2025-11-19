// Experiment 9B: TabBar & TabBarView
// ----------------------------------
// This experiment demonstrates how to create tabs using TabBar
// and show screens inside TabBarView.

import 'package:flutter/material.dart';

class Exp9B extends StatelessWidget {
  const Exp9B({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DefaultTabController(
        length: 3, // number of tabs
        child: Scaffold(
          appBar: AppBar(
            title: const Text("Experiment 9B - TabBar"),
            bottom: const TabBar(
              tabs: [
                Tab(icon: Icon(Icons.home), text: "Home"),
                Tab(icon: Icon(Icons.search), text: "Search"),
                Tab(icon: Icon(Icons.person), text: "Profile"),
              ],
            ),
          ),

          body: const TabBarView(
            children: [
              Center(child: Text("Home Tab", style: TextStyle(fontSize: 24))),
              Center(child: Text("Search Tab", style: TextStyle(fontSize: 24))),
              Center(child: Text("Profile Tab", style: TextStyle(fontSize: 24))),
            ],
          ),
        ),
      ),
    );
  }
}
