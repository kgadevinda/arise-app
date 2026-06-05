import 'package:flutter/material.dart';
import '../../features/challenge/screens/create_profile_screen.dart';
import '../../features/challenge/screens/home_screen.dart';
import '../../features/challenge/screens/select_path_screen.dart';
import '../../features/challenge/screens/start_screen.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case StartScreen.routeName:
        return MaterialPageRoute(builder: (_) => const StartScreen());
      case CreateProfileScreen.routeName:
        return MaterialPageRoute(builder: (_) => const CreateProfileScreen());
      case SelectPathScreen.routeName:
        return MaterialPageRoute(builder: (_) => const SelectPathScreen());
      case HomeScreen.routeName:
      default:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
    }
  }
}
