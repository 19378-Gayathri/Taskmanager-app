import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class SettingsProvider
    extends ChangeNotifier {
  bool notifications = true;

  SettingsProvider() {
    load();
  }

  void load() {
    final box = Hive.box("settings");

    notifications = box.get(
      "notifications",
      defaultValue: true,
    );

    notifyListeners();
  }

  Future<void> setNotifications(
      bool value) async {
    notifications = value;

    final box = Hive.box("settings");

    await box.put(
      "notifications",
      value,
    );

    notifyListeners();
  }
}