import 'package:flutter/material.dart';
import '../../../core/services/local_storage.dart';
import '../models/challenge_model.dart';
import '../models/path_option.dart';

class ChallengeProvider extends ChangeNotifier {
  ChallengeProvider({required LocalStorage localStorage})
    : _localStorage = localStorage;

  static const _hunterNameKey = 'hunter_name';
  static const _selectedPathKey = 'selected_path';

  final LocalStorage _localStorage;
  final List<ChallengeModel> _challenges = [];
  String _hunterName = '';
  int _selectedPathIndex = 0;
  bool _isLoaded = false;

  List<ChallengeModel> get challenges => List.unmodifiable(_challenges);
  List<PathOption> get pathOptions => challengePathOptions;
  String get hunterName => _hunterName;
  int get selectedPathIndex => _selectedPathIndex;
  PathOption get selectedPath => pathOptions[_selectedPathIndex];
  bool get isLoaded => _isLoaded;

  Future<void> loadProfile() async {
    _hunterName = await _localStorage.readString(_hunterNameKey) ?? '';

    final savedPathId = await _localStorage.readString(_selectedPathKey);
    final savedPathIndex = pathOptions.indexWhere(
      (path) => path.id == savedPathId,
    );
    if (savedPathIndex >= 0) {
      _selectedPathIndex = savedPathIndex;
    }

    _isLoaded = true;
    notifyListeners();
  }

  void setHunterName(String value) {
    if (_hunterName == value) return;
    _hunterName = value;
    notifyListeners();
  }

  void selectPath(int index) {
    if (index == _selectedPathIndex ||
        index < 0 ||
        index >= pathOptions.length) {
      return;
    }
    _selectedPathIndex = index;
    notifyListeners();
  }

  Future<void> saveHunterName() async {
    await _localStorage.saveString(_hunterNameKey, _hunterName.trim());
  }

  Future<void> confirmSelectedPath() async {
    await saveHunterName();
    await _localStorage.saveString(_selectedPathKey, selectedPath.id);
  }

  void setChallenges(List<ChallengeModel> challenges) {
    _challenges
      ..clear()
      ..addAll(challenges);
    notifyListeners();
  }
}
