import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:movie_app/core/utils/my_assets.dart';
import 'package:movie_app/core/utils/my_colors.dart';
import 'package:movie_app/core/utils/my_styles.dart';

class MovieStatsRow extends StatelessWidget {
  const MovieStatsRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 21.0.w),
          child: Divider(color: MyColors.bluishGray, thickness: 1),
        ),
        Gap(10.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 21.0.w),
          child: Row(
            children: [
              SvgPicture.asset(MyAssets.eyeIcon, width: 17.w, height: 17.h),
              Gap(4.w),
              Text("2.3M views", style: MyStyles.textStyle13Regular),

              Spacer(),

              SvgPicture.asset(
                MyAssets.handsClapping,
                width: 17.w,
                height: 17.h,
              ),
              Gap(4.w),
              Text("2K clap", style: MyStyles.textStyle13Regular),

              Spacer(),

              SvgPicture.asset(MyAssets.seasonsIcon, width: 17.w, height: 17.h),
              Gap(4.w),
              Text("4 Seasons", style: MyStyles.textStyle13Regular),
            ],
          ),
        ),
        Gap(10.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 21.0.w),
          child: Divider(color: MyColors.bluishGray, thickness: 1),
        ),
      ],
    );
  }
}
