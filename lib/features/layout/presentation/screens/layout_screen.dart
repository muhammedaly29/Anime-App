import 'package:flutter/material.dart';
import 'package:movie_app/core/utils/my_assets.dart';
import 'package:movie_app/features/layout/presentation/screens/widgets/custom_bottom_nav_bar.dart';
import '../../../home/presentation/screens/home_screen.dart';

class LayoutScreen extends StatefulWidget {
  const LayoutScreen({super.key});

  @override
  State<LayoutScreen> createState() => _LayoutScreenState();
}

class _LayoutScreenState extends State<LayoutScreen> {
  int selectedIndex = 0;

  final List<Widget> pages = const [HomeScreen(),];

  final List<String> icons = [
    MyAssets.homeIcon,
    MyAssets.movieIcon,
    MyAssets.searchIcon,
    MyAssets.worldIcon,
    MyAssets.settingsIcon,
  ];

  final List<String> labels = [
    "Home",
    "Library",
    "Search",
    "World",
    "Settings",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[selectedIndex],
      bottomNavigationBar: CustomBottomNavBar(
        selectedIndex: selectedIndex,
        svgIcons: icons,
        labels: labels,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
      ),
    );
  }
}
