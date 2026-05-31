import 'package:flutter/material.dart';
import 'package:vivify_v0/Screens/cameraScreen.dart';
import 'package:vivify_v0/utils/bg_color.dart';

class CustomSearchBar extends StatefulWidget {
  const CustomSearchBar({super.key});

  @override
  State<CustomSearchBar> createState() => _CustomSearchBarState();
}

class _CustomSearchBarState extends State<CustomSearchBar> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.07,
      margin: const EdgeInsets.symmetric(horizontal: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),

        gradient: AppGradients.searchcolour,

        border: Border.all(color: Colors.blueAccent.withOpacity(0.18)),

        boxShadow: [
          BoxShadow(
            color: Colors.blueAccent.withOpacity(0.12),
            blurRadius: 16,
            spreadRadius: 1,
          ),
        ],
      ),

      child: Row(
        children: [
          const Icon(Icons.search, color: Colors.white60, size: 24),

          const SizedBox(width: 12),

          Expanded(
            child: TextField(
              cursorColor: Colors.white,

              style: const TextStyle(color: Colors.white, fontSize: 16),

              decoration: InputDecoration(
                filled: false,

                contentPadding: EdgeInsets.zero,

                border: InputBorder.none,

                hintText: "Ask question",

                hintStyle: TextStyle(color: Colors.white38, fontSize: 15),
              ),
            ),
          ),

          Container(width: 1, height: 24, color: Colors.white12),

          const SizedBox(width: 10),
          IconButton(
            onPressed: () {
              Navigator.push(
                context,

                MaterialPageRoute(builder: (context) => Camerascreen()),
              );
            },
            icon: Icon(
              Icons.document_scanner_outlined,
              color: Colors.white60,
              size: 22,
            ),
          ),
        ],
      ),
    );
  }
}
