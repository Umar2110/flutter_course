import 'package:flutter/material.dart';

class Info extends ChangeNotifier {
  final List<String> items = [];

  void getdata(String value) {
    items.add(value);
    notifyListeners();
  }
}
