import 'package:flutter/material.dart';
import 'package:vivify_v0/utils/bg_color.dart';

class Gamesscreen extends StatefulWidget {
  const Gamesscreen({super.key});

  @override
  State<Gamesscreen> createState() => _GamesscreenState();
}

class _GamesscreenState extends State<Gamesscreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox.expand(
        child: Container(
          decoration: BoxDecoration(gradient: AppGradients.primary),
          child: Center(
            child: Text("Games", style: TextStyle(color: Colors.white)),
          ),
        ),
      ),
    );
  }
}
