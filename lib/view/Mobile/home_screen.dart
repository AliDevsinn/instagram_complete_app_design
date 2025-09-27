import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
import 'package:instagram_complete_app_design/view/Mobile/message_screen.dart';
import 'package:instagram_complete_app_design/view/Mobile/notification_screen.dart';
import 'package:instagram_complete_app_design/view/Mobile/profile_screen.dart';
import 'package:instagram_complete_app_design/view/Mobile/reel_screen.dart';
import 'package:instagram_complete_app_design/view/Mobile/search_screen.dart';
import 'package:instagram_complete_app_design/view/constants.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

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
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            automaticallyImplyLeading: false,
            pinned: false,
            floating: true,
            snap: true,
            backgroundColor: Constants().bg,
            surfaceTintColor: Constants().bg,
            title: Container(
              height: size.height * 0.033,
              width: size.width * 0.2577,
              color: Colors.transparent,
              child: Image.asset(
                "assets/name.jpg",
                fit: BoxFit.fill,
                filterQuality: FilterQuality.high,
              ),
            ),
            actions: [
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => NotificationScreen()),
                  );
                },
                child: SizedBox(
                  height: size.height * 0.022,
                  width: size.width * 0.057,
                  child: Image.asset("assets/fv.jpg", fit: BoxFit.fill),
                ),
              ),
              SizedBox(width: 30),
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => MessageScreen()),
                  );
                },
                child: SizedBox(
                  height: size.height * 0.026,
                  width: size.width * 0.058,
                  child: Image.asset("assets/mes.jpg", fit: BoxFit.fill),
                ),
              ),
              SizedBox(width: 17),
            ],
          ),

          SliverToBoxAdapter(
            child: Column(
              children: [
                Container(
                  height: size.height * 0.13,
                  width: size.width,
                  color: Color(0xff0C0F14),
                  child: Row(
                    children: [
                      SizedBox(width: size.width * 0.04),
                      Column(
                        children: [
                          Container(
                            height: size.height * 0.097,
                            width: size.width * 0.22,
                            color: Colors.transparent,
                            child: Image.asset(
                              "assets/acc1.png",
                              fit: BoxFit.fill,
                              // color: Colors.white,
                            ),
                          ),
                          SizedBox(height: size.height * 0.001),
                          Text(
                            'Your story',
                            style: TextStyle(color: Constants().white),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate((context, index) {
              return Column(
                children: [
                  Container(
                    height: size.height * 0.07,
                    width: size.width,
                    color: Color(0xff0C0F14),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundImage: AssetImage("assets/ad1.png"),
                      ),
                      title: Text(
                        "Lords.lawcollege",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      subtitle: Text(
                        "Sponsored",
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
                                SizedBox(height: size.height * 0.019),
                                Container(
                                  height: size.height * 0.031,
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
                            SizedBox(width: size.width * 0.02),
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
                        image: AssetImage("assets/ad.jpg"),
                        fit: BoxFit.fill,
                      ),
                    ),
                  ),

                  // SizedBox(height: 10),
                  Container(
                    height: size.height * 0.042,
                    width: size.width,
                    // color: Color(0xff0C0F14),
                    color: Colors.blue,
                    child: Row(
                      children: [
                        SizedBox(width: 20),
                        Text(
                          "Sign up",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 15.5,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Spacer(),
                        Icon(
                          Icons.arrow_forward_ios_rounded,
                          color: Colors.white,
                          size: 15,
                        ),
                        SizedBox(width: 13),
                      ],
                    ),
                  ),
                  Container(
                    height: size.height * 0.042,
                    width: size.width,
                    color: Color(0xff0C0F14),
                    child: Row(
                      children: [
                        SizedBox(width: size.width * 0.03),
                        Image.asset(
                          "assets/fv.jpg",
                          height: size.height * 0.0235,
                        ),
                        SizedBox(width: 30),
                        Image.asset(
                          "assets/cmn.jpg",
                          height: size.height * 0.0235,
                        ),
                        SizedBox(width: 30),
                        Image.asset(
                          "assets/sh.jpg",
                          height: size.height * 0.0235,
                        ),
                        SizedBox(width: 30),
                        Spacer(),
                        Image.asset(
                          "assets/sv.jpg",
                          height: size.height * 0.0235,
                        ),
                        SizedBox(width: size.width * 0.04),
                      ],
                    ),
                  ),
                  Container(
                    height: size.height * 0.055,
                    width: size.width,
                    color: Color(0xff0C0F14),
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Row(
                        children: [
                          Text(
                            "Lords.lawcollege",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          AutoSizeText(
                            "  Admission open in LLb.4-years program",
                            style: TextStyle(color: Colors.white, fontSize: 14),
                            softWrap: true,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            }, childCount: 10),
          ),
        ],
      ),
    );
  }
}
