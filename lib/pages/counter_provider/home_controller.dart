import 'package:flutter/material.dart';

class HomeController extends ChangeNotifier {
  int counter = 0;

  increment() {
    this.counter++;
    notifyListeners();
  }

  decrement() {
    this.counter--;
    notifyListeners();
  }

  reset() {
    this.counter = 0;
    notifyListeners();
  }
}
