import 'package:flutter/material.dart';
import '../../features/challenge/screens/home_screen.dart';
import '../../features/challenge/screens/challenge_screen.dart';
import '../../features/challenge/screens/start_screen.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case StartScreen.routeName:
        return MaterialPageRoute(builder: (_) => const StartScreen());
      case ChallengeScreen.routeName:
        return MaterialPageRoute(builder: (_) => const ChallengeScreen());
      case HomeScreen.routeName:
      default:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
    }
  }
}
