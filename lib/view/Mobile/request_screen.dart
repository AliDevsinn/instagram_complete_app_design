import 'package:flutter/material.dart';
import 'package:instagram_complete_app_design/view/Mobile/hidden_req_screen.dart';
import 'package:instagram_complete_app_design/view/constants.dart';

class RequestScreen extends StatelessWidget {
  const RequestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: InkWell(
          onTap: () {
            Navigator.pop(context);
          },
          child: ImageIcon(
            AssetImage("assets/arr.png"),
            size: 20,
            color: Colors.white,
          ),
        ),
        backgroundColor: Color(0xff0C0F14),
        title: Text(
          "Message requests",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900),
        ),
      ),

      backgroundColor: Constants().bg,
      body: Column(
        children: [
          SizedBox(height: size.height * 0.02),
          InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => HiddenReqScreen()),
              );
            },
            child: ListTile(
              leading: Container(
                height: size.height * 0.06,
                width: size.height * 0.06,
                decoration: BoxDecoration(
                  border: Border.all(color: Constants().white, width: 0.02),
                  shape: BoxShape.circle,
                  image: DecorationImage(image: AssetImage("assets/hdr.png")),
                ),
              ),
              title: Text(
                "Hidden Requests",
                style: TextStyle(
                  color: Constants().white,
                  fontWeight: FontWeight.w600,
                  fontSize: 14.7,
                ),
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "0",
                    style: TextStyle(
                      color: Constants().white,
                      fontWeight: FontWeight.w600,
                      fontSize: 14.7,
                    ),
                  ),
                  SizedBox(width: size.width * 0.02),
                  Icon(
                    Icons.arrow_forward_ios,
                    color: Constants().white,
                    size: 14.7,
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: size.height * 0.35),
          Image.asset(
            "assets/reqm.png",
            height: size.height * 0.105,
            filterQuality: FilterQuality.high,
            fit: BoxFit.fill,
          ),
          SizedBox(height: size.height * 0.005),
          Text(
            "No Message requests",
            style: TextStyle(
              color: Constants().white,
              fontWeight: FontWeight.w800,
              fontSize: 23,
            ),
          ),
          SizedBox(height: size.height * 0.005),
          Text(
            "You dont have any message requests.",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Constants().white,
              fontWeight: FontWeight.w600,
              fontSize: 14.7,
            ),
          ),
        ],
      ),
    );
  }
}
