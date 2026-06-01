import 'package:flutter/material.dart';
import '../widgets/challenge_header.dart';
import '../widgets/challenge_card.dart';

class ChallengeScreen extends StatelessWidget {
  static const String routeName = '/challenge';

  const ChallengeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Challenge')),
      body: Column(
        children: const [
          ChallengeHeader(),
          Expanded(child: ChallengeCard()),
        ],
      ),
    );
  }
}
