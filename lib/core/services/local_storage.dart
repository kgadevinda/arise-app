import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  late final SharedPreferences _preferences;

  Future<void> init() async {
    _preferences = await SharedPreferences.getInstance();
  }

  Future<void> saveString(String key, String value) async {
    await _preferences.setString(key, value);
  }

  Future<String?> readString(String key) async {
    return _preferences.getString(key);
  }
}
