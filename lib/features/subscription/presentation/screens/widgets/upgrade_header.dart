import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:movie_app/core/utils/my_assets.dart';
import 'package:movie_app/core/utils/my_colors.dart';
import 'package:movie_app/core/utils/my_styles.dart';

class UpgradeHeader extends StatelessWidget {
  const UpgradeHeader({super.key});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 66.h),
              child: Text(
                "Upgrade Plan",
                style: MyStyles.textStyle22Bold.copyWith(
                  color: MyColors.darkBackground,
                ),
              ),
            ),
            Row(
              children: [
                IconButton(
                  icon: SvgPicture.asset(
                    MyAssets.xIcon,
                    width: 27.w,
                    height: 27.h,
                  ),
                  onPressed: () {},
                ),
              ],
            ),
          ],
        ),
        Gap(9.h),
        SvgPicture.asset(MyAssets.rocket, width: 200.w, height: 200.h),
        Gap(9.h),
        Text(
          "Seamless Anime\nExperience, Ad-Free.",
          textAlign: TextAlign.center,
          style: MyStyles.textStyle24Bold.copyWith(
            color: MyColors.darkBackground,
          ),
        ),
        Gap(4.h),
        Text(
          "Enjoy unlimited anime streaming without interruptions.",
          textAlign: TextAlign.center,
          style: MyStyles.textStyle14Semibold.copyWith(
            color: MyColors.textGray,
          ),
        ),
      ],
    );
  }
}
