import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:movie_app/features/home/presentation/screens/widgets/movie_card.dart';

class MoviesListView extends StatelessWidget {
  const MoviesListView({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 265.h,
      width: double.infinity,
      child: ListView(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        children: [
          MovieCard(
            image:
                "assets/images/481992416_17939967158868126_6411770039441930267_n 1.png",
            name: "Detective Conan",
            type: "Mystery",
            rating: 5.0,
          ),
          Gap(14.w),
          MovieCard(
            image: "assets/images/Hunter-x-hunter-phantom-rouge-poster 1.png",
            name: "Hunter x Hunter",
            type: "Adventure",
            rating: 5.0,
          ),
          Gap(14.w),
          MovieCard(
            image: "assets/images/images 1.png",
            name: "Dragon Ball Z",
            type: "Action",
            rating: 5.0,
          ),
        ],
      ),
    );
  }
}
