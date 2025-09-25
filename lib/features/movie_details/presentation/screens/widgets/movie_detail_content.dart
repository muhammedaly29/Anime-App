import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:movie_app/features/movie_details/presentation/screens/widgets/movie_description.dart';
import 'package:movie_app/features/movie_details/presentation/screens/widgets/movie_stats_row.dart';
import 'package:movie_app/features/movie_details/presentation/screens/widgets/movie_tags_row.dart';

class MovieDetailContent extends StatelessWidget {
  const MovieDetailContent({super.key});
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MovieTagsRow(),
        Gap(23.h),
        MovieStatsRow(),
        Gap(8.h),
        MovieDescription(),
        Gap(16.h),
      ],
    );
  }
}
