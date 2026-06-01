import 'package:flutter/material.dart';
import 'challenge_screen.dart';

class HomeScreen extends StatelessWidget {
  static const String routeName = '/';

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Center(
        child: ElevatedButton(
          onPressed: () =>
              Navigator.pushNamed(context, ChallengeScreen.routeName),
          child: const Text('Go to Challenge'),
        ),
      ),
    );
  }
}
