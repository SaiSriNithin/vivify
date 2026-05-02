import 'package:flutter/material.dart';
import 'package:vivify_v0/utils/bg_color.dart';

class Historyscreen extends StatefulWidget {
  const Historyscreen({super.key});

  @override
  State<Historyscreen> createState() => _HistoryscreenState();
}

class _HistoryscreenState extends State<Historyscreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox.expand(
        child: Container(
          decoration: BoxDecoration(gradient: AppGradients.primary),
          child: Center(
            child: Text("History", style: TextStyle(color: Colors.white)),
          ),
        ),
      ),
    );
  }
}
