import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'core/navigation/app_router.dart';
import 'features/challenge/screens/start_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mobile Design',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      initialRoute: StartScreen.routeName,
      onGenerateRoute: AppRouter.generateRoute,
    );
  }
}
