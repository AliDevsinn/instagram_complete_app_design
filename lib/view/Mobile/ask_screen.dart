import 'package:flutter/material.dart';
import 'package:instagram_complete_app_design/view/constants.dart';

class AskScreen extends StatelessWidget {
  const AskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Constants().bg,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: size.height * 0.1,
            width: size.width,
            decoration: BoxDecoration(
              color: Constants().bg,
              boxShadow: [
                BoxShadow(
                  color: Constants().grey.withOpacity(0.5),
                  spreadRadius: 0.33,
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    InkWell(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: ImageIcon(
                        AssetImage("assets/arr.png"),
                        size: 55,
                        color: Constants().white,
                      ),
                    ),
                    Image.asset(
                      "assets/ai2.png",
                      height: 25,
                      fit: BoxFit.fill,
                      filterQuality: FilterQuality.high,
                    ),
                    Flexible(
                      child: TextField(
                        style: TextStyle(color: Constants().white),
                        decoration: InputDecoration(
                          hintText: "Ask Meta AI or search",
                          hintStyle: TextStyle(
                            color: Constants().white,
                            fontSize: 19,
                            fontWeight: FontWeight.w600,
                          ),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(horizontal: 10),
                        ),
                      ),
                    ),
                    Image.asset("assets/asks.png", height: 32),
                    SizedBox(width: size.width * 0.04),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: size.height * 0.016),
          Text(
            "   More Suggestions",
            style: TextStyle(
              color: Constants().white,
              fontSize: size.width * 0.037,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
