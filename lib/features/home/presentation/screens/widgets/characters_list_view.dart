import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:movie_app/features/home/presentation/screens/widgets/character.dart';

class CharactersListView extends StatelessWidget {
  const CharactersListView({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 190.h,
      width: double.infinity,
      child: ListView(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        children: [
          Character(
            image: "assets/images/Ellipse 1.png",
            name: "Gon Freecss",
            anime: "Hunter x Hunter",
          ),
          Gap(20.w),
          Character(
            image: "assets/images/Ellipse 1 (1).png",
            name: "Naruto Uzumaki",
            anime: "Naruto",
          ),
          Gap(20.w),
          Character(
            image: "assets/images/Ellipse 1 (2).png",
            name: "Luffy",
            anime: "One Piece",
          ),
        ],
      ),
    );
  }
}
