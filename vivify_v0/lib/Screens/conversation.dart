import 'package:flutter/material.dart';
import 'package:vivify_v0/utils/bg_color.dart';

class Conversation extends StatefulWidget {
  const Conversation({super.key});

  @override
  State<Conversation> createState() => _ConversationState();
}

class _ConversationState extends State<Conversation> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox.expand(
        child: Container(
          decoration: BoxDecoration(gradient: AppGradients.primary),
          child: Center(
            child: Text("Conversation", style: TextStyle(color: Colors.white)),
          ),
        ),
      ),
    );
  }
}
