// ignore_for_file: file_names
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:vivify_v0/Screens/conversation.dart';
import 'package:vivify_v0/Screens/gamesScreen.dart';
import 'package:vivify_v0/Screens/historyScreen.dart';
import 'package:vivify_v0/Screens/homescreen.dart';
import 'package:vivify_v0/Screens/settings.dart';
import 'package:vivify_v0/utils/bg_color.dart';

class Navbar extends StatefulWidget {
  const Navbar({super.key});

  @override
  State<Navbar> createState() => _NavbarState();
}

class _NavbarState extends State<Navbar> {
  int index = 2;
  final screens = [
    const Historyscreen(),
    const Conversation(),
    const Homescreen(),
    const Gamesscreen(),
    const Settings(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[index],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(gradient: AppGradients.secondary),
        child: CurvedNavigationBar(
          index: index,
          onTap: (index) => setState(() => this.index = index),
          items: <Widget>[
            Icon(Icons.history, size: 30, color: Colors.white),
            Icon(Icons.list, size: 30, color: Colors.white),
            Icon(Icons.camera_alt_rounded, size: 30, color: Colors.white),
            Icon(Icons.games_rounded, size: 30, color: Colors.white),
            Icon(Icons.settings, size: 30, color: Colors.white),
          ],
          //backgroundColor: Color.fromARGB(223, 7, 0, 38),
          backgroundColor: Colors.transparent,
          color: Colors.transparent,
        ),
      ),
    );
  }
}
