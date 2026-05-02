import 'package:flutter/material.dart';
import 'package:vivify_v0/utils/bg_color.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox.expand(
        child: Container(
          decoration: BoxDecoration(gradient: AppGradients.primary),
          child: Center(
            child: Text("Hello", style: TextStyle(color: Colors.white)),
          ),
        ),
      ),
    );
  }
}
