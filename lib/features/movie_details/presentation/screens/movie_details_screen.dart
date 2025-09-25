// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:movie_app/core/utils/my_colors.dart';
import 'package:movie_app/features/movie_details/presentation/screens/widgets/movie_action_buttons.dart';
import 'package:movie_app/features/movie_details/presentation/screens/widgets/movie_detail_content.dart';
import 'package:movie_app/features/movie_details/presentation/screens/widgets/movie_poster_background.dart';

class MovieDetailScreen extends StatelessWidget {
  const MovieDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(color: MyColors.deepViolet),
          Positioned(
            bottom: -80.h,
            left: -20.w,
            child: Container(
              width: 120.w,
              height: 120.h,
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  colors: [
                    Color(0xFF713649).withOpacity(0.20),
                    Color(0xFF713649).withOpacity(0.12),
                    Color(0xFF713649).withOpacity(0.03),
                  ],
                ),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Color(0xFF713649).withOpacity(0.15),
                    blurRadius: 15.r,
                    spreadRadius: 3.r,
                    offset: Offset(0, 3.h),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 130.h,
            right: -50.w,
            child: Container(
              width: 150.w,
              height: 150.h,
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  colors: [
                    Color(0xFF713649).withOpacity(0.30),
                    Color(0xFF713649).withOpacity(0.05),
                    Color(0xFF713649).withOpacity(0.06),
                  ],
                ),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Color(0xFF713649).withOpacity(0.3),
                    blurRadius: 18.r,
                    spreadRadius: 4.r,
                    offset: Offset(0, 4.h),
                  ),
                ],
              ),
            ),
          ),
          SingleChildScrollView(
            child: Column(
              children: [
                const MoviePosterBackground(),
                Gap(70.h),
                const MovieDetailContent(),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: const MovieActionButtons(),
    );
  }
}
