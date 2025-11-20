import 'package:flutter/material.dart';

class CounterProvider extends ChangeNotifier {
  int _value = 0;

  void increament() {
    _value++;
    notifyListeners();
  }

  void deacreament() {
    if (_value > 0) {
      _value--;
      notifyListeners();
    }
  }

  void reset() {
    _value = 0;
    notifyListeners();
  }

  int get count {
    return _value;
  }
}
