// Experiment 5B: Checkbox, Radio Button, Switch
// ---------------------------------------------
// This experiment demonstrates interactive input controls like
// Checkbox, Radio, and Switch widgets in Flutter.

import 'package:flutter/material.dart';

class Exp5B extends StatefulWidget {
  const Exp5B({super.key});

  @override
  State<Exp5B> createState() => _Exp5BState();
}

class _Exp5BState extends State<Exp5B> {
  bool isChecked = false;
  String gender = "";
  bool isSwitched = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text("Experiment 5B - Form Controls")),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              // CHECKBOX
              CheckboxListTile(
                title: const Text("Accept Terms & Conditions"),
                value: isChecked,
                onChanged: (value) {
                  setState(() {
                    isChecked = value!;
                  });
                },
              ),

              const SizedBox(height: 20),

              // RADIO BUTTONS
              const Text("Select Gender:", style: TextStyle(fontSize: 20)),
              RadioListTile(
                title: const Text("Male"),
                value: "Male",
                groupValue: gender,
                onChanged: (value) {
                  setState(() {
                    gender = value.toString();
                  });
                },
              ),
              RadioListTile(
                title: const Text("Female"),
                value: "Female",
                groupValue: gender,
                onChanged: (value) {
                  setState(() {
                    gender = value.toString();
                  });
                },
              ),

              const SizedBox(height: 20),

              // SWITCH
              SwitchListTile(
                title: const Text("Enable Notifications"),
                value: isSwitched,
                onChanged: (value) {
                  setState(() {
                    isSwitched = value;
                  });
                },
              ),

              const SizedBox(height: 20),

              // OUTPUT DISPLAY
              Text(
                "Checked: $isChecked\nGender: $gender\nNotifications: $isSwitched",
                style: const TextStyle(fontSize: 20),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
