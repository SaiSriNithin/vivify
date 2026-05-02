import 'package:flutter/material.dart';
import 'package:vivify_v0/utils/bg_color.dart';

class Settings extends StatefulWidget {
  const Settings({super.key});

  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox.expand(
        child: Container(
          decoration: BoxDecoration(gradient: AppGradients.primary),
          child: Center(
            child: Text("Settings", style: TextStyle(color: Colors.white)),
          ),
        ),
      ),
    );
  }
}
