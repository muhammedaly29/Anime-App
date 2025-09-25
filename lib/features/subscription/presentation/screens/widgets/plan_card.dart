import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:movie_app/core/utils/my_assets.dart';
import 'package:movie_app/core/utils/my_colors.dart';
import 'package:movie_app/core/utils/my_styles.dart';
class SubscriptionOption extends StatelessWidget {
  final String title;
  final String price;
  final String duration;
  final bool isSelected;
  final VoidCallback onTap;

  const SubscriptionOption({
    super.key,
    required this.title,
    required this.price,
    required this.duration,
    required this.isSelected,
    required this.onTap,
  });
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 342.w,
        height: 102.h,
        decoration: BoxDecoration(
          color: isSelected ? MyColors.darkBackground : MyColors.white,
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 14.w),
          child: Row(
            children: [
              Image.asset(MyAssets.packageIcon),
              Gap(22.w),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 21.5.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: MyStyles.textStyle16Semibold.copyWith(
                          color: isSelected
                              ? MyColors.white
                              : MyColors.darkBackground,
                        ),
                      ),
                      Row(
                        children: [
                          Text(
                            price,
                            style: MyStyles.textStyle14Bold.copyWith(
                              color: isSelected
                                  ? MyColors.white
                                  : MyColors.darkBackground,
                            ),
                          ),
                          Text(
                            " / $duration",
                            style: MyStyles.textStyle14Bold.copyWith(
                              color: MyColors.lavender,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        "Include Family Sharing",
                        style: MyStyles.textStyle12Bold.copyWith(
                          color: MyColors.lavender,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                width: 24.w,
                height: 24.h,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: MyColors.darkBackground),
                  color: isSelected ? MyColors.primaryPurple : MyColors.white,
                ),
                child: isSelected
                    ? Icon(
                        Icons.check,
                        size: 16,
                        color: MyColors.darkBackground,
                      )
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}