import 'package:flutter/material.dart';
import 'package:instagram_complete_app_design/view/Mobile/home_screen.dart';
import 'package:instagram_complete_app_design/view/constants.dart';

class StartupScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Schedule navigation after the first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(Duration(seconds: 2), () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => HomeScreen()),
        );
      });
    });

    return Scaffold(
      body: Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(color: Constants().black),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: MediaQuery.of(context).size.height * 0.34),
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.22,
              width: MediaQuery.of(context).size.width * 0.515,
              child: Image.asset("assets/logo.jpg", fit: BoxFit.fill),
            ),
            SizedBox(height: MediaQuery.of(context).size.height * 0.3),
            Image.asset("assets/meta.png"),
          ],
        ),
      ),
    );
  }
}
