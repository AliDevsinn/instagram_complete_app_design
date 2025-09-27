import 'package:flutter/material.dart';
import 'package:instagram_complete_app_design/view/Mobile/follow_screen.dart';
import 'package:instagram_complete_app_design/view/Mobile/home_screen.dart';
import 'package:instagram_complete_app_design/view/Mobile/profile_screen.dart';
import 'package:instagram_complete_app_design/view/Mobile/reel_screen.dart';
import 'package:instagram_complete_app_design/view/Mobile/search_screen.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomAppBar(
        height: 65,
        color: Color(0xff0C0F14),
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

      backgroundColor: Color(0xff0C0F14),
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
          "Notifications",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900),
        ),
      ),
      body: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => FollowScreen()),
          );
        },
        child: Container(
          height: 60,
          width: MediaQuery.of(context).size.width,
          color: Colors.transparent,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(width: 7),
                Container(
                  height: 44,
                  width: 44,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage("assets/not2.png"),
                    ),
                    // color: Colors.white,
                    border: Border.all(color: Color.fromARGB(255, 59, 60, 63)),
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Follow requests",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      "Approve or ignore requests",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
