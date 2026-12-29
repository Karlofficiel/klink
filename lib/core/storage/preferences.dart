import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class Preferences {
  static const String _themeKey = 'karlink_theme';
  static const String _stateKey = 'karlink_local_state';

  Future<String> getTheme() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString(_themeKey) ?? 'light';
  }

  Future<void> setTheme(String value) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(_themeKey, value);
  }

  Future<Map<String, dynamic>?> getState() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? raw = prefs.getString(_stateKey);
    if (raw == null || raw.isEmpty) return null;
    final dynamic decoded = jsonDecode(raw);
    if (decoded is Map<String, dynamic>) return decoded;
    if (decoded is Map) return Map<String, dynamic>.from(decoded);
    return null;
  }

  Future<void> setState(Map<String, dynamic> value) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(_stateKey, jsonEncode(value));
  }
}
