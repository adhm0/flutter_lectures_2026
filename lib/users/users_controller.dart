import 'package:flutter/material.dart';

class UsersController extends ChangeNotifier {
  TextEditingController userField = TextEditingController();

  List<String> users = [];
  bool isLoading = false;

  add(String name) async {
    isLoading = true;
    notifyListeners();
    await Future.delayed(Duration(seconds: 1));
    if (name.length > 0) users.add(name);
    userField.text = '';
    isLoading = false;
    notifyListeners();
  }

  remove(String name) async {
    isLoading = true;

    notifyListeners();
    await Future.delayed(Duration(seconds: 1));

    users = users.where((user) => user != name).toList();
    isLoading = false;

    notifyListeners();
  }

  bool isEmpty() {
    return users.length == 0;
  }
}
