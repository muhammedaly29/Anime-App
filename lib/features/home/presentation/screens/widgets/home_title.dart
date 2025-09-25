import 'package:flutter/widgets.dart';
import 'package:movie_app/core/utils/my_colors.dart';
import 'package:movie_app/core/utils/my_styles.dart';

class HomeTitle extends StatelessWidget {
  const HomeTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'Where Anime Comes Alive',
      style: MyStyles.textStyle24Bold.copyWith(
        color: MyColors.darkBackground,
      ),
    );
  }
}
