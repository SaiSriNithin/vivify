import 'package:flutter/material.dart';
import 'package:vivify_v0/utils/bg_color.dart';

class Camerascreen extends StatefulWidget {
  const Camerascreen({super.key});

  @override
  State<Camerascreen> createState() => _CamerascreenState();
}

class _CamerascreenState extends State<Camerascreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox.expand(
        child: Container(
          decoration: BoxDecoration(gradient: AppGradients.primary),
          child: Center(
            child: Text("Camera", style: TextStyle(color: Colors.white)),
          ),
        ),
      ),
    );
  }
}
