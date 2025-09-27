import 'package:flutter/material.dart';
import 'package:instagram_complete_app_design/view/Mobile/profile_screen.dart';

void main(List<String> args) {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // home: StartupScreen(),
      // home: HomeScreen(),
      // home: NotificationScreen(),
      // home: StartupScreen(),
      // home: FollowScreen(),
      // home: MessageScreen(),
      // home: AskScreen(),
      // home: RequestScreen(),
      // home: HiddenReqScreen(),
      // home: SearchScreen(),
      // home: SearchVid(),
      // home: ExploreScreen(),
      // home: ReelScreen(),
      home: ProfileScreen(),
    );
  }
}
