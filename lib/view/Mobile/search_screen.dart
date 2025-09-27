import 'package:flutter/material.dart';
import 'package:instagram_complete_app_design/view/Mobile/explore_screen.dart';
import 'package:instagram_complete_app_design/view/Mobile/home_screen.dart';
import 'package:instagram_complete_app_design/view/Mobile/profile_screen.dart';
import 'package:instagram_complete_app_design/view/Mobile/reel_screen.dart';
import 'package:instagram_complete_app_design/view/Mobile/search_vid.dart';
import 'package:instagram_complete_app_design/view/constants.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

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
                child: Image.asset(
                  "assets/hm1.png",
                  height: 25,
                  color: Constants().white,
                ),
              ),
              Image.asset("assets/src1.jpg", height: 25),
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
            centerTitle: false,
            surfaceTintColor: Constants().bg,
            elevation: 20,
            // pinned: false,
            floating: true,
            snap: true,

            toolbarHeight: 55,
            backgroundColor: Constants().bg,
            title: Padding(
              padding: const EdgeInsets.only(bottom: 5),
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => SearchVid()),
                  );
                },
                child: Container(
                  height: 43,
                  width: size.width,
                  decoration: BoxDecoration(
                    color: Constants().g2,
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: Image.asset("assets/srs2.jpg", height: 20),
                      ),
                      SizedBox(width: 7),
                      Text(
                        "Search with Meta AI",
                        style: TextStyle(
                          color: Constants().white,
                          fontSize: 15.7,
                          fontWeight: FontWeight.w500,
                          leadingDistribution: TextLeadingDistribution.even,
                          letterSpacing: 0.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(child: SizedBox(height: 10)),
          SliverGrid.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 2,
              mainAxisSpacing: 2,
            ),
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.all(1.0),
                child: InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => ExploreScreen()),
                    );
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Constants().g2,
                      borderRadius: BorderRadius.circular(0),
                    ),
                    child: Image.asset(
                      "assets/ntr2.webp",
                      fit: BoxFit.cover,
                      filterQuality: FilterQuality.high,
                    ),
                  ),
                ),
              );
            },
            itemCount: 102,
          ),
        ],
      ),
      // GridView.builder(
      //   gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
      //     crossAxisCount: 3,
      //     crossAxisSpacing: 2,mainAxisSpacing: 2
      //   ),
      //   itemBuilder: (context, index) {
      //     return Padding(
      //       padding: const EdgeInsets.all(1.0),
      //       child: Container(
      //         decoration: BoxDecoration(
      //           color: Constants().g2,
      //           borderRadius: BorderRadius.circular(0),
      //         ),
      //         child: Image.asset(
      //           "assets/ntr2.webp",
      //           fit: BoxFit.cover,
      //           filterQuality: FilterQuality.high,
      //         ),
      //       ),
      //     );
      //   },
      //   itemCount: 30,
      // ),
    );
  }
}
