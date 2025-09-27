import 'package:flutter/material.dart';
import 'package:instagram_complete_app_design/view/Mobile/home_screen.dart';
import 'package:instagram_complete_app_design/view/Mobile/profile_screen.dart';
import 'package:instagram_complete_app_design/view/Mobile/reel_screen.dart';
import 'package:instagram_complete_app_design/view/Mobile/search_screen.dart';
import 'package:instagram_complete_app_design/view/constants.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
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
      backgroundColor: Constants().bg,
      appBar: AppBar(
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
          "Explore",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w900,
            fontSize: 20.5,
            letterSpacing: 0.9,
          ),
        ),
      ),
      body: ListView.builder(
        itemBuilder: (context, index) {
          return Column(
            children: [
              Container(
                height: size.height * 0.07,
                width: size.width,
                color: Color(0xff0C0F14),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundImage: AssetImage("assets/accs.png"),
                  ),
                  title: Text(
                    "Ali",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  subtitle: Text(
                    "Explore.org",
                    style: TextStyle(color: Colors.white, fontSize: 14),
                  ),
                  trailing: SizedBox(
                    height: size.height * 0.06,
                    width: size.width * 0.3,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // SizedBox(width: 50),
                        Column(
                          children: [
                            SizedBox(height: size.height * 0.017),
                            Container(
                              height: size.height * 0.034,
                              width: size.width * 0.178,
                              decoration: BoxDecoration(
                                color: Color(0xff2B2E35),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Center(
                                child: Text(
                                  "Follow",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(width: size.width * 0.04),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            SizedBox(height: size.height * 0.025),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                SizedBox(width: size.width * 0.03),
                                Image.asset(
                                  "assets/more.png",
                                  height: size.height * 0.024,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Container(
                height: size.height * 0.44,
                width: size.width,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("assets/ntr2.webp"),
                    fit: BoxFit.fill,
                  ),
                ),
              ),

              // SizedBox(height: 10),
              Container(
                height: size.height * 0.042,
                width: size.width,
                color: Color(0xff0C0F14),
                child: Row(
                  children: [
                    SizedBox(width: size.width * 0.03),
                    Image.asset("assets/fv.jpg", height: size.height * 0.0235),
                    SizedBox(width: 30),
                    Image.asset("assets/cmn.jpg", height: size.height * 0.0235),
                    SizedBox(width: 30),
                    Image.asset("assets/sh.jpg", height: size.height * 0.0235),
                    SizedBox(width: 30),
                    Spacer(),
                    Image.asset("assets/sv.jpg", height: size.height * 0.0235),
                    SizedBox(width: size.width * 0.04),
                  ],
                ),
              ),
              Container(
                height: size.height * 0.055,
                width: size.width,
                color: Constants().bg,
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Row(
                    children: [
                      Text(
                        "Beautiful picture of nature",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
