import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class MoviePosterBackground extends StatelessWidget {
  const MoviePosterBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 520.h,
      width: double.infinity,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: Image.asset(
              "assets/images/4cc0861e-40ee-4f28-8cfb-6bae9edb5f7b 1.png",
              fit: BoxFit.fill,
            ),
          ),
          Positioned(
            top: 455.h,
            left: 115.w,
            child: SvgPicture.asset("assets/images/Group 15 (1).svg"),
          ),
        ],
      ),
    );
  }
}
