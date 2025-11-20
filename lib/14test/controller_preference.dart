import 'package:flutter/material.dart';

class ControllerPreference extends ChangeNotifier {
  bool _isdark = true;

  bool get isdarrk => _isdark;

  ThemeMode get currentThemeMode => _isdark ? ThemeMode.dark : ThemeMode.light;

  void togglingtheme() {
    _isdark = !_isdark;
    notifyListeners();
  }
}
