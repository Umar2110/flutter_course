import 'package:flutter/material.dart';
import 'package:flutter_course/14/shared_preference.dart';

class ThemeProvider extends ChangeNotifier {
  // private field to track theme state
  bool _isDark = true;
  int num = 0;

  // getter to access current state
  bool get isDark => _isDark;

  // returns ThemeMode for MaterialApp
  ThemeMode get currentThemeMode => _isDark ? ThemeMode.light : ThemeMode.dark;

  // toggle between light and dark
  void toggleTheme() {
    _isDark = !_isDark;

    notifyListeners(); // tells app to rebuild
  }

  void upgrad() {
    upgradation().upgradvalue();
    notifyListeners();
  }

  int get value => upgradation.value;

  // optional: directly set theme (for switch button)
}
