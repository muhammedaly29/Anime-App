import 'package:flutter/widgets.dart';
import 'package:movie_app/core/utils/my_colors.dart';

class GradientBackground extends StatelessWidget {
  
  const GradientBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            MyColors.lightLavender,
            MyColors.white,
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      
    );
  }
}
