import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movie_app/core/utils/my_colors.dart';
import 'package:movie_app/core/utils/my_styles.dart';

class UpgradeButton extends StatelessWidget {
  const UpgradeButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        // TODO: Handle payment flow
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: MyColors.primaryPurple,
        minimumSize: Size.fromHeight(46.h),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30.r),
        ),
      ),
      child: Text(
        "Continue",
        style: MyStyles.textStyle14Bold.copyWith(color: MyColors.white),
      ),
    );
  }
}
