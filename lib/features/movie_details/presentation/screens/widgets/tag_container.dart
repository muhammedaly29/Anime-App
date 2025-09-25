import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movie_app/core/utils/my_colors.dart';
import 'package:movie_app/core/utils/my_styles.dart';

class TagContainer extends StatelessWidget {
  final String label;
  const TagContainer(this.label, {super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 35.h,
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: MyColors.purpleTaupe,
        borderRadius: BorderRadius.circular(17.r),
        boxShadow: [
          BoxShadow(
            color: MyColors.black.withOpacity(0.3),
            blurRadius: 4,
            spreadRadius: 0,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      alignment: Alignment.center,
      child: Text(
        label,
        style: MyStyles.textStyle13Medium.copyWith(color: MyColors.white),
      ),
    );
  }
}
