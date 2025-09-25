import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:movie_app/core/utils/app_router.dart';
import 'package:movie_app/core/utils/my_assets.dart';
import 'package:movie_app/core/utils/my_colors.dart';
import 'package:movie_app/core/utils/my_styles.dart';

class MovieCard extends StatelessWidget {
  final String image;
  final String name;
  final String type;
  final double rating;
  const MovieCard({
    super.key,
    required this.image,
    required this.name,
    required this.type,
    required this.rating,
  });
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        GoRouter.of(context).push(AppRouter.kMovieDetails);
      },
      child: SizedBox(
        width: 184.w,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.asset(
                    image,
                    width: 184.w,
                    height: 220.h,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 6.w,
                      vertical: 2.h,
                    ),
                    decoration: BoxDecoration(
                      color: MyColors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SvgPicture.asset(
                          MyAssets.starRateIcon,
                          width: 10.w,
                          height: 10.h,
                        ),
                        Gap(2.w),
                        Text(
                          rating.toString(),
                          style: MyStyles.textStyle12Medium.copyWith(
                            color: MyColors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            Gap(8.h),
            Text(
              name,
              style: MyStyles.textStyle14Bold.copyWith(
                color: MyColors.darkBackground,
              ),
              textAlign: TextAlign.center,
            ),
            Text(
              type,
              style: MyStyles.textStyle12Medium.copyWith(
                color: MyColors.textGray,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
