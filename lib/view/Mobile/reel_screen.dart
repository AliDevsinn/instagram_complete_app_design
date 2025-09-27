import 'package:flutter/material.dart';
import 'package:instagram_complete_app_design/view/Mobile/home_screen.dart';
import 'package:instagram_complete_app_design/view/Mobile/profile_screen.dart';
import 'package:instagram_complete_app_design/view/Mobile/search_screen.dart';
import 'package:instagram_complete_app_design/view/constants.dart';

class ReelScreen extends StatefulWidget {
  const ReelScreen({super.key});

  @override
  State<ReelScreen> createState() => _ReelScreenState();
}

class _ReelScreenState extends State<ReelScreen> {
  late PageController _pageController;
  final List<String> items = List.generate(6, (i) => 'Reel ${i + 1}');

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 0);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Constants().bg,
      bottomNavigationBar: BottomAppBar(
        height: 65,
        color: Constants().bg,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 0, 10, 10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              InkWell(
                onTap:
                    () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => HomeScreen()),
                    ),
                child: Image.asset(
                  "assets/hm1.png",
                  height: 25,
                  color: Constants().white,
                ),
              ),
              InkWell(
                onTap:
                    () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => SearchScreen()),
                    ),
                child: Image.asset("assets/src.jpg", height: 25),
              ),
              Image.asset("assets/new.jpg", height: 23),
              Image.asset("assets/rel1.jpg", height: 31),
              InkWell(
                onTap:
                    () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => ProfileScreen()),
                    ),
                child: Image.asset(
                  "assets/accs.png",
                  height: 30,
                  fit: BoxFit.cover,
                ),
              ),
            ],
          ),
        ),
      ),

      // NestedScrollView provides a floating + snapping SliverAppBar above the PageView.
      body: NestedScrollView(
        headerSliverBuilder:
            (context, innerBoxIsScrolled) => [
              SliverAppBar(
                floating: true,
                snap: true,
                backgroundColor: Constants().bg,
                expandedHeight: 60,
                automaticallyImplyLeading: false,
                centerTitle: true,
                title: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      "assets/reel.jpg",
                      height: 21.5,
                      width: 55,
                      fit: BoxFit.fill,
                    ),
                    SizedBox(width: 35),
                    Image.asset(
                      "assets/friends.jpg",
                      height: 20.5,
                      width: 75,
                      fit: BoxFit.fill,
                    ),
                  ],
                ),

                // optional action / leading widgets:
              ),
            ],
        body: SizedBox.expand(
          child: PageView.builder(
            controller: _pageController,
            scrollDirection: Axis.vertical,
            physics: const PageScrollPhysics(),
            itemCount: items.length,
            itemBuilder: (context, index) {
              // Replace this with your video player or asset image widget.
              return Stack(
                fit: StackFit.expand,
                children: [
                  // full-screen content
                  Container(
                    color:
                        Colors
                            .primaries[index % Colors.primaries.length]
                            .shade800,
                    child: Center(
                      child: Text(
                        items[index],
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 44,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  // overlay UI (caption, actions)
                  Positioned(
                    left: 16,
                    bottom: 40,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        CircleAvatar(
                          radius: 20,
                          backgroundImage: AssetImage("assets/accs.png"),
                        ),
                        SizedBox(width: 6),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Username',
                              style: TextStyle(
                                color: Constants().white,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 2),
                            SizedBox(
                              width: size.width * 0.44,
                              child: Text(
                                'demo caption for the reel ${index + 1}.',
                                style: TextStyle(
                                  color: Constants().white.withOpacity(0.9),
                                ),
                              ),
                            ),
                          ],
                        ),

                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 13.5,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            border: Border.all(color: Constants().white),
                            color: Colors.transparent,
                            borderRadius: BorderRadius.circular(9),
                          ),
                          child: Text(
                            'Follow',
                            style: TextStyle(
                              color: Constants().white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    right: 12,
                    bottom: 70,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        ImageIcon(
                          AssetImage("assets/fv1.png"),
                          size: 26,
                          color: Constants().white,
                        ),
                        const SizedBox(height: 40),
                        ImageIcon(
                          AssetImage("assets/cmn1.png"),
                          size: 26,
                          color: Constants().white,
                        ),
                        SizedBox(height: 40),
                        ImageIcon(
                          AssetImage("assets/repo.png"),
                          size: 30,
                          color: Constants().white,
                        ),
                        const SizedBox(height: 40),
                        ImageIcon(
                          AssetImage("assets/sh1.png"),
                          size: 26,
                          color: Constants().white,
                        ),
                        SizedBox(height: 50),
                        ImageIcon(
                          AssetImage("assets/more.png"),
                          size: 30,
                          color: Constants().white,
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
