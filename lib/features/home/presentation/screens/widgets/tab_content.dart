import 'package:flutter/widgets.dart';
import 'package:movie_app/features/home/presentation/screens/widgets/all_movie_tab_content.dart';

class TabContent extends StatelessWidget {
  final int selectedIndex;

  const TabContent({super.key, required this.selectedIndex});

  @override
  Widget build(BuildContext context) {
    return IndexedStack(index: selectedIndex, children: [AllMovieTabContent()]);
  }
}
