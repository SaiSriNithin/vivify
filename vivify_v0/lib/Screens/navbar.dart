import 'package:flutter/material.dart';
import 'package:vivify_v0/Screens/cameraScreen.dart';
import 'package:vivify_v0/Screens/conversation.dart';
import 'package:vivify_v0/Screens/gamesScreen.dart';
import 'package:vivify_v0/Screens/homescreen.dart';
import 'package:vivify_v0/Screens/settings.dart';
import 'package:vivify_v0/utils/bg_color.dart';

class Navbar extends StatefulWidget {
  const Navbar({super.key});

  @override
  State<Navbar> createState() => _NavbarState();
}

class _NavbarState extends State<Navbar> {
  int index = 0;

  final screens = [
    const Homescreen(),
    const Conversation(),
    const Camerascreen(),
    const Gamesscreen(),
    const Settings(),
  ];

  final icons = [
    Icons.home_rounded,
    Icons.view_list_outlined,
    Icons.camera_alt_rounded,
    Icons.games_rounded,
    Icons.settings,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: const Color(0xFF0A0A2A),

      body: screens[index],

      // ---------------- FAB ----------------
      floatingActionButton: Transform.translate(
        offset: const Offset(0, -10),

        child: Container(
          height: 72,
          width: 72,

          decoration: BoxDecoration(
            shape: BoxShape.circle,

            gradient: AppGradients.secondary,

            boxShadow: [
              BoxShadow(
                color: Colors.blue.withOpacity(0.35),
                blurRadius: 20,
                spreadRadius: 3,
              ),
            ],
          ),

          child: FloatingActionButton(
            elevation: 0,
            backgroundColor: Colors.transparent,

            onPressed: () {
              setState(() {
                index = 2;
              });
            },

            child: const Icon(
              Icons.camera_alt_rounded,
              color: Colors.white,
              size: 30,
            ),
          ),
        ),
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      // ---------------- NAVBAR ----------------
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          gradient: AppGradients.secondary,

          borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
        ),

        child: BottomAppBar(
          shape: const CircularNotchedRectangle(),
          notchMargin: 10,

          color: Colors.transparent,
          elevation: 0,

          child: SizedBox(
            height: 75,

            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,

              children: [
                buildNavItem(0),
                buildNavItem(1),

                const SizedBox(width: 35),

                buildNavItem(3),
                buildNavItem(4),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ---------------- NAV ITEM ----------------

  Widget buildNavItem(int i) {
    bool selected = index == i;

    return GestureDetector(
      onTap: () {
        setState(() {
          index = i;
        });
      },

      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),

        padding: const EdgeInsets.all(10),

        decoration: BoxDecoration(
          shape: BoxShape.circle,

          color: selected ? Colors.white.withOpacity(0.15) : Colors.transparent,
        ),

        child: Icon(
          icons[i],

          size: 30,

          color: selected ? Colors.white : Colors.white54,
        ),
      ),
    );
  }
}
