import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:movie_app/core/utils/my_assets.dart';
import 'package:movie_app/core/utils/my_colors.dart';
import 'package:movie_app/core/utils/my_styles.dart';
import 'package:movie_app/features/movie_details/presentation/screens/widgets/custom_action_button.dart';

class MovieActionButtons extends StatelessWidget {
  const MovieActionButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 77.h,
      decoration: const BoxDecoration(color: MyColors.darkIndigo),
      child: Padding(
        padding: EdgeInsets.all(15.w),
        child: Row(
          children: [
            CustomActionButton(
              text: "Preview",
              icon: MyAssets.previewIcon,
              backgroundColor: MyColors.grayishPurple,
              textStyle: MyStyles.textStyle15Semibold.copyWith(
                color: MyColors.white,
              ),
              onPressed: () {},
            ),
            Gap(16.w),
            CustomActionButton(
              text: "Watch Now",
              icon: MyAssets.eyeIcon,
              backgroundColor: MyColors.primaryPurple,
              textStyle: MyStyles.textStyle15Semibold.copyWith(
                color: MyColors.white,
              ),
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}
