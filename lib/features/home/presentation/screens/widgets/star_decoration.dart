import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:movie_app/core/utils/my_assets.dart';

class StarDecoration extends StatelessWidget {
  const StarDecoration({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: -40.h,
      right: 0.w,
      child: SvgPicture.asset(MyAssets.starBg1, width: 432.w, height: 432.h),
    );
  }
}
