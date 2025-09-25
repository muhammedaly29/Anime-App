import 'package:go_router/go_router.dart';
import 'package:movie_app/features/home/presentation/screens/home_screen.dart';
import 'package:movie_app/features/layout/presentation/screens/layout_screen.dart';
import 'package:movie_app/features/movie_details/presentation/screens/movie_details_screen.dart';
import 'package:movie_app/features/subscription/presentation/screens/upgrade_plan_screen.dart';

abstract class AppRouter {
  static const String kLayoutScreen = '/';
  static const String kHomeScreen = '/home_screen';
  static const String kUpgradePlanScreen = '/upgrade_plan_screen';
  static const String kMovieDetails = '/movie_details_screen';

  static final GoRouter router = GoRouter(
    routes: [
      GoRoute(
        path: kLayoutScreen,
        builder: (context, state) => const LayoutScreen(),
      ),
      GoRoute(
        path: kHomeScreen,
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: kUpgradePlanScreen,
        builder: (context, state) => const UpgradePlanScreen(),
      ),
      GoRoute(
        path: kMovieDetails,
        builder: (context, state) => const MovieDetailScreen(),
      ),
    ],
  );
}
