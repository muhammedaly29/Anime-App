import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:movie_app/core/utils/my_styles.dart';
import 'package:movie_app/features/home/presentation/screens/widgets/characters_list_view.dart';
import 'package:movie_app/features/home/presentation/screens/widgets/movies_list_view.dart';

class AllMovieTabContent extends StatelessWidget {
  const AllMovieTabContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MoviesListView(),
        Gap(24.h),
        Text("Top Characters", style: MyStyles.textStyle24Bold),
        Gap(24.h),
        CharactersListView(),
      ],
    );
  }
}
