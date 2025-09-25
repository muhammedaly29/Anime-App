import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:movie_app/core/utils/my_colors.dart';
import 'package:movie_app/core/utils/my_styles.dart';

class Character extends StatelessWidget {
  const Character({
    super.key,
    required this.image,
    required this.name,
    required this.anime,
  });
  final String image;
  final String name;
  final String anime;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(radius: 50.r, backgroundImage: AssetImage(image)),
        Gap(10.h),
        Text(
          name,
          style: MyStyles.textStyle16Semibold.copyWith(
            color: MyColors.darkBackground,
          ),
        ),
        Gap(6.h),
        Text(
          anime,
          style: MyStyles.textStyle14Semibold.copyWith(
            color: MyColors.textGray,
          ),
        ),
      ],
    );
  }
}
