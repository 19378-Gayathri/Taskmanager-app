import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class ThemeProvider extends ChangeNotifier {
  bool _isDark = false;

  bool get isDark => _isDark;

  ThemeProvider() {
    loadTheme();
  }

  void loadTheme() {
    final box = Hive.box("settings");

    _isDark = box.get(
      "darkMode",
      defaultValue: false,
    );

    notifyListeners();
  }

  Future<void> toggleTheme(
      bool value) async {
    _isDark = value;

    final box = Hive.box("settings");

    await box.put(
      "darkMode",
      value,
    );

    notifyListeners();
  }
}