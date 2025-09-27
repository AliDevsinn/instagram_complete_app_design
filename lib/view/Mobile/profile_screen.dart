import 'package:flutter/material.dart';
import 'package:instagram_complete_app_design/view/Mobile/home_screen.dart';
import 'package:instagram_complete_app_design/view/Mobile/message_screen.dart';
import 'package:instagram_complete_app_design/view/Mobile/notification_screen.dart';
import 'package:instagram_complete_app_design/view/Mobile/reel_screen.dart';
import 'package:instagram_complete_app_design/view/Mobile/search_screen.dart';
import 'package:instagram_complete_app_design/view/constants.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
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
              Image.asset("assets/new.jpg", height: 26),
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
            title: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  height: 18,
                  width: 15,
                  color: Colors.transparent,
                  child: Image.asset("assets/lock.jpg", fit: BoxFit.fill),
                ),
                SizedBox(width: 10),
                Container(
                  height: size.height * 0.033,
                  width: size.width * 0.2577,
                  color: Colors.transparent,
                  child: Text(
                    "Ali",
                    style: TextStyle(
                      letterSpacing: 1,
                      fontSize: 26,
                      color: Constants().white,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ],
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
                  height: 30,
                  width: 30,
                  child: Image.asset("assets/th.jpg", fit: BoxFit.fill),
                ),
              ),
              SizedBox(width: 30),
              SizedBox(
                height: 28,
                width: 28,
                child: Image.asset("assets/new.jpg"),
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
                  child: Image.asset("assets/dr.jpg", fit: BoxFit.fill),
                ),
              ),
              SizedBox(width: 17),
            ],
          ),

          SliverToBoxAdapter(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: size.height * 0.12,
                  width: size.width,
                  color: Constants().bg,
                  child: Row(
                    children: [
                      SizedBox(width: size.width * 0.04),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            height: 115,
                            width: 95,

                            color: Colors.transparent,
                            child: Image.asset(
                              "assets/accp.jpg",

                              fit: BoxFit.fill,
                              // color: Colors.white,
                            ),
                          ),
                          SizedBox(width: size.width * 0.001),
                          Padding(
                            padding: const EdgeInsets.only(left: 10, top: 35),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  ' Ali',
                                  style: TextStyle(
                                    color: Constants().white,
                                    fontSize: 17,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                                SizedBox(height: 1.5),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          '0',
                                          style: TextStyle(
                                            color: Constants().white,
                                            fontSize: 15,
                                            fontWeight: FontWeight.w900,
                                          ),
                                        ),

                                        Text(
                                          'posts',
                                          style: TextStyle(
                                            color: Constants().white,
                                            fontSize: 15,
                                            fontWeight: FontWeight.w500,
                                            letterSpacing: -.3,
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(width: size.width * 0.13),
                                    Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          '0',
                                          style: TextStyle(
                                            color: Constants().white,
                                            fontSize: 15,
                                            fontWeight: FontWeight.w900,
                                          ),
                                        ),

                                        Text(
                                          'followers',
                                          style: TextStyle(
                                            color: Constants().white,
                                            fontSize: 15,
                                            fontWeight: FontWeight.w500,
                                            letterSpacing: -.3,
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(width: size.width * 0.13),
                                    Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          '0',
                                          style: TextStyle(
                                            color: Constants().white,
                                            fontSize: 15,
                                            fontWeight: FontWeight.w900,
                                          ),
                                        ),

                                        Text(
                                          'following',
                                          style: TextStyle(
                                            color: Constants().white,
                                            fontSize: 15,
                                            fontWeight: FontWeight.w500,
                                            letterSpacing: -.3,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 13, top: 12),
                      child: Container(
                        height: 32.7,
                        width: size.width * 0.42,
                        decoration: BoxDecoration(
                          color: Constants().g3,
                          borderRadius: BorderRadius.circular(7.8),
                        ),
                        child: Center(
                          child: Text(
                            "Edit Profile",
                            style: TextStyle(
                              color: Constants().white,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 6, top: 13),
                      child: Container(
                        height: 32.7,
                        width: size.width * 0.42,
                        decoration: BoxDecoration(
                          color: Constants().g3,
                          borderRadius: BorderRadius.circular(7.8),
                        ),
                        child: Center(
                          child: Text(
                            "Share profile",
                            style: TextStyle(
                              color: Constants().white,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 6, top: 13),
                      child: Container(
                        height: 32.7,
                        width: size.width * 0.083,
                        decoration: BoxDecoration(
                          color: Constants().g3,
                          borderRadius: BorderRadius.circular(7.8),
                        ),
                        child: Center(
                          child: Image.asset(
                            "assets/add.jpg",
                            height: size.height * 0.022,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 22, top: 20),
                  child: Text(
                    "Discover people",
                    style: TextStyle(
                      color: Constants().white,
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                      letterSpacing: 1,
                    ),
                  ),
                ),
                SizedBox(height: size.height * 0.001),
                Container(
                  height: size.height * 0.24,
                  width: size.width,
                  color: Constants().bg,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Container(
                            height: size.height * 0.216,
                            width: size.width * 0.35,
                            decoration: BoxDecoration(
                              shape: BoxShape.rectangle,
                              color: Constants().g2,
                              border: Border.all(
                                color: Constants().g3,
                                width: 0.5,
                              ),
                              borderRadius: BorderRadius.circular(7),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SizedBox(height: 7),

                                CircleAvatar(
                                  radius: 45,
                                  backgroundImage: AssetImage(
                                    "assets/accs.png",
                                  ),
                                ),
                                SizedBox(height: 6),
                                Text(
                                  "UserName",
                                  style: TextStyle(
                                    color: Constants().white,
                                    fontWeight: FontWeight.w900,
                                    fontSize: 18,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                                SizedBox(height: 1),
                                Text(
                                  "Suggested for you",
                                  style: TextStyle(
                                    color: Constants().white,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 11,
                                    letterSpacing: -.5,
                                  ),
                                ),
                                SizedBox(height: 15),
                                Container(
                                  height: 26,
                                  width: size.width * 0.25,
                                  decoration: BoxDecoration(
                                    color: Constants().blue,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Center(
                                    child: Text(
                                      "Follow",
                                      style: TextStyle(
                                        color: Constants().white,
                                        fontWeight: FontWeight.w700,
                                        fontSize: 13,
                                        // letterSpacing: -.5,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Container(
                            height: size.height * 0.216,
                            width: size.width * 0.35,
                            decoration: BoxDecoration(
                              shape: BoxShape.rectangle,
                              color: Constants().g2,
                              border: Border.all(
                                color: Constants().g3,
                                width: 0.5,
                              ),
                              borderRadius: BorderRadius.circular(7),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SizedBox(height: 7),

                                CircleAvatar(
                                  radius: 45,
                                  backgroundImage: AssetImage(
                                    "assets/accs.png",
                                  ),
                                ),
                                SizedBox(height: 6),
                                Text(
                                  "UserName",
                                  style: TextStyle(
                                    color: Constants().white,
                                    fontWeight: FontWeight.w900,
                                    fontSize: 18,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                                SizedBox(height: 1),
                                Text(
                                  "Suggested for you",
                                  style: TextStyle(
                                    color: Constants().white,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 11,
                                    letterSpacing: -.5,
                                  ),
                                ),
                                SizedBox(height: 15),
                                Container(
                                  height: 26,
                                  width: size.width * 0.25,
                                  decoration: BoxDecoration(
                                    color: Constants().blue,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Center(
                                    child: Text(
                                      "Follow",
                                      style: TextStyle(
                                        color: Constants().white,
                                        fontWeight: FontWeight.w700,
                                        fontSize: 13,
                                        // letterSpacing: -.5,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Container(
                            height: size.height * 0.216,
                            width: size.width * 0.35,
                            decoration: BoxDecoration(
                              shape: BoxShape.rectangle,
                              color: Constants().g2,
                              border: Border.all(
                                color: Constants().g3,
                                width: 0.5,
                              ),
                              borderRadius: BorderRadius.circular(7),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SizedBox(height: 7),

                                CircleAvatar(
                                  radius: 45,
                                  backgroundImage: AssetImage(
                                    "assets/accs.png",
                                  ),
                                ),
                                SizedBox(height: 6),
                                Text(
                                  "UserName",
                                  style: TextStyle(
                                    color: Constants().white,
                                    fontWeight: FontWeight.w900,
                                    fontSize: 18,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                                SizedBox(height: 1),
                                Text(
                                  "Suggested for you",
                                  style: TextStyle(
                                    color: Constants().white,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 11,
                                    letterSpacing: -.5,
                                  ),
                                ),
                                SizedBox(height: 15),
                                Container(
                                  height: 26,
                                  width: size.width * 0.25,
                                  decoration: BoxDecoration(
                                    color: Constants().blue,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Center(
                                    child: Text(
                                      "Follow",
                                      style: TextStyle(
                                        color: Constants().white,
                                        fontWeight: FontWeight.w700,
                                        fontSize: 13,
                                        // letterSpacing: -.5,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Container(
                            height: size.height * 0.216,
                            width: size.width * 0.35,
                            decoration: BoxDecoration(
                              shape: BoxShape.rectangle,
                              color: Constants().g2,
                              border: Border.all(
                                color: Constants().g3,
                                width: 0.5,
                              ),
                              borderRadius: BorderRadius.circular(7),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SizedBox(height: 7),

                                CircleAvatar(
                                  radius: 45,
                                  backgroundImage: AssetImage(
                                    "assets/accs.png",
                                  ),
                                ),
                                SizedBox(height: 6),
                                Text(
                                  "UserName",
                                  style: TextStyle(
                                    color: Constants().white,
                                    fontWeight: FontWeight.w900,
                                    fontSize: 18,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                                SizedBox(height: 1),
                                Text(
                                  "Suggested for you",
                                  style: TextStyle(
                                    color: Constants().white,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 11,
                                    letterSpacing: -.5,
                                  ),
                                ),
                                SizedBox(height: 15),
                                Container(
                                  height: 26,
                                  width: size.width * 0.25,
                                  decoration: BoxDecoration(
                                    color: Constants().blue,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Center(
                                    child: Text(
                                      "Follow",
                                      style: TextStyle(
                                        color: Constants().white,
                                        fontWeight: FontWeight.w700,
                                        fontSize: 13,
                                        // letterSpacing: -.5,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Container(
                            height: size.height * 0.216,
                            width: size.width * 0.35,
                            decoration: BoxDecoration(
                              shape: BoxShape.rectangle,
                              color: Constants().g2,
                              border: Border.all(
                                color: Constants().g3,
                                width: 0.5,
                              ),
                              borderRadius: BorderRadius.circular(7),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SizedBox(height: 7),

                                CircleAvatar(
                                  radius: 45,
                                  backgroundImage: AssetImage(
                                    "assets/accs.png",
                                  ),
                                ),
                                SizedBox(height: 6),
                                Text(
                                  "UserName",
                                  style: TextStyle(
                                    color: Constants().white,
                                    fontWeight: FontWeight.w900,
                                    fontSize: 18,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                                SizedBox(height: 1),
                                Text(
                                  "Suggested for you",
                                  style: TextStyle(
                                    color: Constants().white,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 11,
                                    letterSpacing: -.5,
                                  ),
                                ),
                                SizedBox(height: 15),
                                Container(
                                  height: 26,
                                  width: size.width * 0.25,
                                  decoration: BoxDecoration(
                                    color: Constants().blue,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Center(
                                    child: Text(
                                      "Follow",
                                      style: TextStyle(
                                        color: Constants().white,
                                        fontWeight: FontWeight.w700,
                                        fontSize: 13,
                                        // letterSpacing: -.5,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Container(
                            height: size.height * 0.216,
                            width: size.width * 0.35,
                            decoration: BoxDecoration(
                              shape: BoxShape.rectangle,
                              color: Constants().g2,
                              border: Border.all(
                                color: Constants().g3,
                                width: 0.5,
                              ),
                              borderRadius: BorderRadius.circular(7),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SizedBox(height: 7),

                                CircleAvatar(
                                  radius: 45,
                                  backgroundImage: AssetImage(
                                    "assets/accs.png",
                                  ),
                                ),
                                SizedBox(height: 6),
                                Text(
                                  "UserName",
                                  style: TextStyle(
                                    color: Constants().white,
                                    fontWeight: FontWeight.w900,
                                    fontSize: 18,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                                SizedBox(height: 1),
                                Text(
                                  "Suggested for you",
                                  style: TextStyle(
                                    color: Constants().white,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 11,
                                    letterSpacing: -.5,
                                  ),
                                ),
                                SizedBox(height: 15),
                                Container(
                                  height: 26,
                                  width: size.width * 0.25,
                                  decoration: BoxDecoration(
                                    color: Constants().blue,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Center(
                                    child: Text(
                                      "Follow",
                                      style: TextStyle(
                                        color: Constants().white,
                                        fontWeight: FontWeight.w700,
                                        fontSize: 13,
                                        // letterSpacing: -.5,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Container(
                            height: size.height * 0.216,
                            width: size.width * 0.35,
                            decoration: BoxDecoration(
                              shape: BoxShape.rectangle,
                              color: Constants().g2,
                              border: Border.all(
                                color: Constants().g3,
                                width: 0.5,
                              ),
                              borderRadius: BorderRadius.circular(7),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SizedBox(height: 7),

                                CircleAvatar(
                                  radius: 45,
                                  backgroundImage: AssetImage(
                                    "assets/accs.png",
                                  ),
                                ),
                                SizedBox(height: 6),
                                Text(
                                  "UserName",
                                  style: TextStyle(
                                    color: Constants().white,
                                    fontWeight: FontWeight.w900,
                                    fontSize: 18,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                                SizedBox(height: 1),
                                Text(
                                  "Suggested for you",
                                  style: TextStyle(
                                    color: Constants().white,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 11,
                                    letterSpacing: -.5,
                                  ),
                                ),
                                SizedBox(height: 15),
                                Container(
                                  height: 26,
                                  width: size.width * 0.25,
                                  decoration: BoxDecoration(
                                    color: Constants().blue,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Center(
                                    child: Text(
                                      "Follow",
                                      style: TextStyle(
                                        color: Constants().white,
                                        fontWeight: FontWeight.w700,
                                        fontSize: 13,
                                        // letterSpacing: -.5,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Container(
                            height: size.height * 0.216,
                            width: size.width * 0.35,
                            decoration: BoxDecoration(
                              shape: BoxShape.rectangle,
                              color: Constants().g2,
                              border: Border.all(
                                color: Constants().g3,
                                width: 0.5,
                              ),
                              borderRadius: BorderRadius.circular(7),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SizedBox(height: 7),

                                CircleAvatar(
                                  radius: 45,
                                  backgroundImage: AssetImage(
                                    "assets/accs.png",
                                  ),
                                ),
                                SizedBox(height: 6),
                                Text(
                                  "UserName",
                                  style: TextStyle(
                                    color: Constants().white,
                                    fontWeight: FontWeight.w900,
                                    fontSize: 18,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                                SizedBox(height: 1),
                                Text(
                                  "Suggested for you",
                                  style: TextStyle(
                                    color: Constants().white,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 11,
                                    letterSpacing: -.5,
                                  ),
                                ),
                                SizedBox(height: 15),
                                Container(
                                  height: 26,
                                  width: size.width * 0.25,
                                  decoration: BoxDecoration(
                                    color: Constants().blue,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Center(
                                    child: Text(
                                      "Follow",
                                      style: TextStyle(
                                        color: Constants().white,
                                        fontWeight: FontWeight.w700,
                                        fontSize: 13,
                                        // letterSpacing: -.5,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Container(
                            height: size.height * 0.216,
                            width: size.width * 0.35,
                            decoration: BoxDecoration(
                              shape: BoxShape.rectangle,
                              color: Constants().g2,
                              border: Border.all(
                                color: Constants().g3,
                                width: 0.5,
                              ),
                              borderRadius: BorderRadius.circular(7),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SizedBox(height: 7),

                                CircleAvatar(
                                  radius: 45,
                                  backgroundImage: AssetImage(
                                    "assets/accs.png",
                                  ),
                                ),
                                SizedBox(height: 6),
                                Text(
                                  "UserName",
                                  style: TextStyle(
                                    color: Constants().white,
                                    fontWeight: FontWeight.w900,
                                    fontSize: 18,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                                SizedBox(height: 1),
                                Text(
                                  "Suggested for you",
                                  style: TextStyle(
                                    color: Constants().white,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 11,
                                    letterSpacing: -.5,
                                  ),
                                ),
                                SizedBox(height: 15),
                                Container(
                                  height: 26,
                                  width: size.width * 0.25,
                                  decoration: BoxDecoration(
                                    color: Constants().blue,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Center(
                                    child: Text(
                                      "Follow",
                                      style: TextStyle(
                                        color: Constants().white,
                                        fontWeight: FontWeight.w700,
                                        fontSize: 13,
                                        // letterSpacing: -.5,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Container(
                            height: size.height * 0.216,
                            width: size.width * 0.35,
                            decoration: BoxDecoration(
                              shape: BoxShape.rectangle,
                              color: Constants().g2,
                              border: Border.all(
                                color: Constants().g3,
                                width: 0.5,
                              ),
                              borderRadius: BorderRadius.circular(7),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SizedBox(height: 7),

                                CircleAvatar(
                                  radius: 45,
                                  backgroundImage: AssetImage(
                                    "assets/accs.png",
                                  ),
                                ),
                                SizedBox(height: 6),
                                Text(
                                  "UserName",
                                  style: TextStyle(
                                    color: Constants().white,
                                    fontWeight: FontWeight.w900,
                                    fontSize: 18,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                                SizedBox(height: 1),
                                Text(
                                  "Suggested for you",
                                  style: TextStyle(
                                    color: Constants().white,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 11,
                                    letterSpacing: -.5,
                                  ),
                                ),
                                SizedBox(height: 15),
                                Container(
                                  height: 26,
                                  width: size.width * 0.25,
                                  decoration: BoxDecoration(
                                    color: Constants().blue,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Center(
                                    child: Text(
                                      "Follow",
                                      style: TextStyle(
                                        color: Constants().white,
                                        fontWeight: FontWeight.w700,
                                        fontSize: 13,
                                        // letterSpacing: -.5,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Container(
                            height: size.height * 0.216,
                            width: size.width * 0.35,
                            decoration: BoxDecoration(
                              shape: BoxShape.rectangle,
                              color: Constants().g2,
                              border: Border.all(
                                color: Constants().g3,
                                width: 0.5,
                              ),
                              borderRadius: BorderRadius.circular(7),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SizedBox(height: 7),

                                CircleAvatar(
                                  radius: 45,
                                  backgroundImage: AssetImage(
                                    "assets/accs.png",
                                  ),
                                ),
                                SizedBox(height: 6),
                                Text(
                                  "UserName",
                                  style: TextStyle(
                                    color: Constants().white,
                                    fontWeight: FontWeight.w900,
                                    fontSize: 18,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                                SizedBox(height: 1),
                                Text(
                                  "Suggested for you",
                                  style: TextStyle(
                                    color: Constants().white,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 11,
                                    letterSpacing: -.5,
                                  ),
                                ),
                                SizedBox(height: 15),
                                Container(
                                  height: 26,
                                  width: size.width * 0.25,
                                  decoration: BoxDecoration(
                                    color: Constants().blue,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Center(
                                    child: Text(
                                      "Follow",
                                      style: TextStyle(
                                        color: Constants().white,
                                        fontWeight: FontWeight.w700,
                                        fontSize: 13,
                                        // letterSpacing: -.5,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Container(
                            height: size.height * 0.216,
                            width: size.width * 0.35,
                            decoration: BoxDecoration(
                              shape: BoxShape.rectangle,
                              color: Constants().g2,
                              border: Border.all(
                                color: Constants().g3,
                                width: 0.5,
                              ),
                              borderRadius: BorderRadius.circular(7),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SizedBox(height: 7),

                                CircleAvatar(
                                  radius: 45,
                                  backgroundImage: AssetImage(
                                    "assets/accs.png",
                                  ),
                                ),
                                SizedBox(height: 6),
                                Text(
                                  "UserName",
                                  style: TextStyle(
                                    color: Constants().white,
                                    fontWeight: FontWeight.w900,
                                    fontSize: 18,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                                SizedBox(height: 1),
                                Text(
                                  "Suggested for you",
                                  style: TextStyle(
                                    color: Constants().white,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 11,
                                    letterSpacing: -.5,
                                  ),
                                ),
                                SizedBox(height: 15),
                                Container(
                                  height: 26,
                                  width: size.width * 0.25,
                                  decoration: BoxDecoration(
                                    color: Constants().blue,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Center(
                                    child: Text(
                                      "Follow",
                                      style: TextStyle(
                                        color: Constants().white,
                                        fontWeight: FontWeight.w700,
                                        fontSize: 13,
                                        // letterSpacing: -.5,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
