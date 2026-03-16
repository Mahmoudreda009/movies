import 'package:flutter/material.dart';
import 'package:movies/screens/browse_screen.dart';
import 'package:movies/screens/home_screen.dart';
import 'package:movies/screens/profile_screen.dart';
import 'package:movies/screens/search_screen.dart';
import 'package:movies/widgets/custom_bottom_nav_bar.dart';

class DashboardScreen extends StatefulWidget {
  final int pageIndex;
  final String? selectedCat;

  const DashboardScreen({
    super.key,
    required this.pageIndex,
    this.selectedCat,
  });

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  late int selectedIndex;

  @override
  void initState() {
    super.initState();
    selectedIndex = widget.pageIndex;
  }

  late final List<Widget> screens = [
    const HomeScreen(),
    const SearchScreen(),
    BrowseScreen(selectedCategory: widget.selectedCat),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          screens[selectedIndex],
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: CustomBottomNavBar(
              selectedIndex: selectedIndex,
              onTabChanged: (index) {
                setState(() {
                  selectedIndex = index;
                });
              },
            ),
          ),
        ],
      ),
    );
  }
}