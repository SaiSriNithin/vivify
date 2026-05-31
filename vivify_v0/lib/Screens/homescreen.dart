import 'package:flutter/material.dart';
import 'package:vivify_v0/utils/bg_color.dart';
import 'package:vivify_v0/utils/searchbar.dart';
import 'package:vivify_v0/widgets/screenBlock.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Color(0xFF0A0A2A),
        title: Text("Hi,user", style: TextStyle(color: Colors.white)),
        actions: [
          GestureDetector(
            onTap: () {
              // Handle profile tap
            },
            child: Container(
              height: 40,
              width: 40,
              margin: EdgeInsets.only(right: 15),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
                image: DecorationImage(
                  image: AssetImage("assets/profile.png"),
                  fit: BoxFit.cover,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.blueAccent.withOpacity(0.18),
                    blurRadius: 15,
                    spreadRadius: 2.5,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Container(
          decoration: BoxDecoration(gradient: AppGradients.primary),
          child: Column(
            children: [
              SizedBox(height: 20),
              Container(
                width: MediaQuery.of(context).size.width * 0.9,
                height: 200,
                decoration: BoxDecoration(
                  gradient: AppGradients.screenblockcolour,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.blueAccent.withValues(alpha: 0.18),
                      blurRadius: 15,
                      spreadRadius: 1,
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Start \nLearning",
                          style: TextStyle(color: Colors.white, fontSize: 28),
                        ),
                        SizedBox(width: 30),
                        Container(
                          height: MediaQuery.of(context).size.height * 0.15,
                          width: MediaQuery.of(context).size.width * 0.35,
                          child: Image.asset("assets/homescreenmain.png"),
                        ),
                      ],
                    ),
                    CustomSearchBar(),
                  ],
                ),
              ),
              SizedBox(height: 30),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Screenblock(
                      img: "assets/sciencecategory.png",
                      name: "Science",
                      uservalue: 0.7,
                    ),
                    SizedBox(width: 20),
                    Screenblock(
                      img: "assets/mathcategory.png",
                      name: "Math",
                      uservalue: 0.4,
                    ),
                    SizedBox(width: 20),
                    Screenblock(
                      img: "assets/historycategory.png",
                      name: "History",
                      uservalue: 0.5,
                    ),
                    SizedBox(width: 20),
                    Screenblock(
                      img: "assets/englishcategory.png",
                      name: "English",
                      uservalue: 0.9,
                    ),
                  ],
                ),
              ),

              SizedBox(height: 1500),
              Center(
                child: Screenblock(
                  img: "assets/mathcategory.png",
                  name: "Math",
                  uservalue: 0.7,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
