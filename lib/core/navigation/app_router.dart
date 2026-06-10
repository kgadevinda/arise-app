import 'package:go_router/go_router.dart';

import '../../features/challenge/screens/create_profile_screen.dart';
import '../../features/challenge/screens/home_screen.dart';
import '../../features/challenge/screens/select_path_screen.dart';
import '../../features/challenge/screens/start_screen.dart';

class AppRouter {
  static final router = GoRouter(
    initialLocation: StartScreen.routeName,
    routes: [
      GoRoute(
        path: StartScreen.routeName,
        builder: (context, state) => const StartScreen(),
      ),
      GoRoute(
        path: CreateProfileScreen.routeName,
        builder: (context, state) => const CreateProfileScreen(),
      ),
      GoRoute(
        path: SelectPathScreen.routeName,
        builder: (context, state) => const SelectPathScreen(),
      ),
      GoRoute(
        path: HomeScreen.routeName,
        builder: (context, state) => const HomeScreen(),
      ),
    ],
  );
}
