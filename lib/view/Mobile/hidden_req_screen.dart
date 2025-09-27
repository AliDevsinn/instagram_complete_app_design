import 'package:flutter/material.dart';
import 'package:instagram_complete_app_design/view/constants.dart';

class HiddenReqScreen extends StatelessWidget {
  const HiddenReqScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        leading: InkWell(
          onTap: () {
            Navigator.pop(context);
          },
          child: ImageIcon(
            AssetImage("assets/arr.png"),
            size: 20,
            color: Constants().white,
          ),
        ),
        backgroundColor: Color(0xff0C0F14),
        title: Text(
          "Hidden Requests",
          style: TextStyle(
            color: Constants().white,
            fontWeight: FontWeight.w900,
            fontSize: 21,
          ),
        ),
      ),
      backgroundColor: Color(0xff0C0F14),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/reqm.png", height: 110),
            SizedBox(height: 7),
            Text(
              "No hidden requests",
              style: TextStyle(
                color: Constants().white,
                fontWeight: FontWeight.w900,
                fontSize: 23,
              ),
            ),
            SizedBox(height: 6),
            Text(
              "Message requests that may be offensive or        \n unwanted will appear here.",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Constants().white,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
