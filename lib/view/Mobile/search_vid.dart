import 'package:flutter/material.dart';
import 'package:instagram_complete_app_design/view/Mobile/home_screen.dart';
import 'package:instagram_complete_app_design/view/Mobile/profile_screen.dart';
import 'package:instagram_complete_app_design/view/Mobile/reel_screen.dart';
import 'package:instagram_complete_app_design/view/Mobile/search_screen.dart';
import 'package:instagram_complete_app_design/view/constants.dart';

class SearchVid extends StatelessWidget {
  const SearchVid({super.key});

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Constants().bg,
      bottomNavigationBar: BottomAppBar(
        height: 65,
        color: Constants().bg,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(13, 0, 10, 10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => HomeScreen()),
                  );
                },
                child: Image.asset("assets/hm.jpg", height: 25),
              ),
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => SearchScreen()),
                  );
                },
                child: Image.asset("assets/src.jpg", height: 25),
              ),
              Image.asset("assets/new.jpg", height: 23),
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => ReelScreen()),
                  );
                },
                child: Image.asset("assets/rel.jpg", height: 25),
              ),
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => ProfileScreen()),
                  );
                },
                child: Image.asset(
                  "assets/accs.png",
                  fit: BoxFit.cover,
                  filterQuality: FilterQuality.high,
                  height: 30,
                ),
              ),
            ],
          ),
        ),
      ),
      appBar: AppBar(
        leading: InkWell(
          onTap: () {
            Navigator.pop(context);
          },
          child: ImageIcon(
            AssetImage("assets/arr.png"),
            size: 18,
            color: Colors.white,
          ),
        ),
        backgroundColor:
            Constants().bg, // Color(0xff1c1c1c), // Constants().bg,
        elevation: 0,
        automaticallyImplyLeading: false,
        centerTitle: true,
        surfaceTintColor: Constants().bg,
        title: Padding(
          padding: const EdgeInsets.only(bottom: 5),
          child: Container(
            height: 43,
            width: size.width,
            decoration: BoxDecoration(
              color: Constants().g2,
              borderRadius: BorderRadius.circular(50),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 10),
                  child: Image.asset("assets/srs2.jpg", height: 20),
                ),
                SizedBox(width: 7),
                Flexible(
                  child: TextField(
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: "Search with Meta AI",
                      hintStyle: TextStyle(
                        color: Constants().white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    style: TextStyle(color: Constants().white),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
