import 'package:flutter/material.dart';

class AppGradients {
  static const LinearGradient primary = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF0A0A2A), Color(0xFF2D2A6E), Color(0xFF151544)],
    stops: [0.1, 0.5, 0.9],
    transform: GradientRotation(0.1),
  );

  static const LinearGradient secondary = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      //Color(0xFF1A1A4F), // top color
      Color.fromARGB(255, 47, 84, 122), // center blend
      Color(0xFF0A0A2A), // bottom color
    ],
    stops: [0.25, 0.95],
  );
}
