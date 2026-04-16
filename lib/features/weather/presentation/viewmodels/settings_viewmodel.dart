import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsViewModel extends ChangeNotifier {
  final SharedPreferences prefs;

  SettingsViewModel({required this.prefs});

  static const String _temperatureUnitKey = 'temperature_unit';
  static const String _isDarkModeKey = 'is_dark_mode';

  String _temperatureUnit = 'C';
  bool _isDarkMode = false;

  String get temperatureUnit => _temperatureUnit;
  bool get isDarkMode => _isDarkMode;

  Future<void> loadSettings() async {
    _temperatureUnit = prefs.getString(_temperatureUnitKey) ?? 'C';
    _isDarkMode = prefs.getBool(_isDarkModeKey) ?? false;
    notifyListeners();
  }

  Future<void> setTemperatureUnit(String unit) async {
    _temperatureUnit = unit;
    await prefs.setString(_temperatureUnitKey, unit);
    notifyListeners();
  }

  Future<void> toggleTheme(bool value) async {
    _isDarkMode = value;
    await prefs.setBool(_isDarkModeKey, value);
    notifyListeners();
  }
}