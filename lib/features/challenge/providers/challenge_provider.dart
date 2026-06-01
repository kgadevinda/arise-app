import 'package:flutter/material.dart';
import '../models/challenge_model.dart';

class ChallengeProvider extends ChangeNotifier {
  final List<ChallengeModel> _challenges = [];

  List<ChallengeModel> get challenges => List.unmodifiable(_challenges);

  void setChallenges(List<ChallengeModel> challenges) {
    _challenges
      ..clear()
      ..addAll(challenges);
    notifyListeners();
  }
}
