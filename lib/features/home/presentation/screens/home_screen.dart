import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:movie_app/features/home/presentation/screens/widgets/custom_tab_bar.dart';
import 'package:movie_app/features/home/presentation/screens/widgets/home_title.dart';
import 'package:movie_app/features/home/presentation/screens/widgets/star_decoration.dart';
import 'package:movie_app/features/home/presentation/screens/widgets/tab_content.dart';
import 'package:movie_app/core/widgets/gradient_background.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;
  final List<String> tabs = [
    "All",
    "Popular",
    "Trending",
    "New Releases",
    "Top Rated",
    "Upcoming",
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          GradientBackground(),
          StarDecoration(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Gap(23.h),
                  HomeTitle(),
                  Gap(24.h),
                  CustomTabBar(
                    tabs: tabs,
                    selectedIndex: selectedIndex,
                    onTabSelected: (index) {
                      setState(() {
                        selectedIndex = index;
                      });
                    },
                  ),
                  Gap(20.h),
                  Expanded(child: TabContent(selectedIndex: selectedIndex)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
