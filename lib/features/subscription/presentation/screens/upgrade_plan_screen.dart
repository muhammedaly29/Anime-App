import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:movie_app/core/utils/my_assets.dart';
import 'package:movie_app/core/widgets/gradient_background.dart';
import 'package:movie_app/features/subscription/presentation/screens/widgets/plan_card.dart';
import 'package:movie_app/features/subscription/presentation/screens/widgets/upgrade_button.dart';
import 'package:movie_app/features/subscription/presentation/screens/widgets/upgrade_header.dart';

class UpgradePlanScreen extends StatefulWidget {
  const UpgradePlanScreen({super.key});
  @override
  State<UpgradePlanScreen> createState() => _UpgradePlanScreenState();
}

class _UpgradePlanScreenState extends State<UpgradePlanScreen> {
  String selected = "";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          GradientBackground(),
          SvgPicture.asset(MyAssets.starBg2, width: 280.w, height: 280.h),
          Positioned(
            top: 207.h,
            left: 245.w,
            child: SvgPicture.asset(
              MyAssets.starBg3,
              width: 280.w,
              height: 280.h,
            ),
          ),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0.w),
              child: Column(
                children: [
                  Gap(33.h),
                  UpgradeHeader(),
                  Gap(39.h),
                  SubscriptionOption(
                    title: "Monthly",
                    price: "\$5 USD",
                    duration: "Month",
                    isSelected: selected == "Monthly",
                    onTap: () {
                      setState(() => selected = "Monthly");
                    },
                  ),
                  Gap(16.h),
                  SubscriptionOption(
                    title: "Annually",
                    price: "\$50 USD",
                    duration: "Year",
                    isSelected: selected == "Annually",
                    onTap: () {
                      setState(() => selected = "Annually");
                    },
                  ),
                  Gap(25.h),
                  UpgradeButton(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
