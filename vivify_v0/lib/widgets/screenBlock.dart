import 'package:flutter/material.dart';
import 'package:vivify_v0/utils/bg_color.dart';

class Screenblock extends StatelessWidget {
  final String? img;
  final String? name;
  final double? uservalue;
  const Screenblock({super.key, this.img, this.name, this.uservalue});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Text("Clicked");
      },
      child: Container(
        decoration: BoxDecoration(
          gradient: AppGradients.screenblockcolour,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Colors.blueAccent.withValues(alpha: 0.18)),
          boxShadow: [
            BoxShadow(
              color: Colors.blueAccent.withValues(alpha: 0.18),
              blurRadius: 15,
              spreadRadius: 1,
            ),
          ],
        ),
        width: MediaQuery.of(context).size.width * 0.3,
        height: MediaQuery.of(context).size.height * 0.21,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: MediaQuery.of(context).size.height * 0.1,
              width: MediaQuery.of(context).size.width * 0.8,
              child: Image.asset(img!),
            ),
            Text(name!, style: TextStyle(color: Colors.white, fontSize: 18)),
            SizedBox(height: 10),
            LinearProgressIndicator(
              value: uservalue!,
              backgroundColor: Colors.white.withValues(alpha: 0.3),
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}
