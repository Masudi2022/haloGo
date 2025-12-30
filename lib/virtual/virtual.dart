import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../components/main_layout.dart';

// Import your actual page widgets here
import '../Home/home.dart';        // Your Home page
import '../explore/explore.dart';      // Your Connect page
import '../Orders/Orders.dart';     // Your Discover page
import '../profile/profile.dart';      // Your Profile page

class VirtualHomePage extends StatefulWidget {
  const VirtualHomePage({Key? key}) : super(key: key);

  @override
  State<VirtualHomePage> createState() => _VirtualHomePageState();
}

class _VirtualHomePageState extends State<VirtualHomePage> {
  int _currentIndex = 0;

  // Your real pages go here
  final List<Widget> _pages = const [
    HomePage(),        // Tab 0
    Explore(),     // Tab 1
    Orders(),    // Tab 2
    Profile(),     // Tab 3
  ];

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      currentIndex: _currentIndex,
      onTap: (index) {
        setState(() {
          _currentIndex = index;
        });
      },
      child: _pages[_currentIndex],
    );
  }
}