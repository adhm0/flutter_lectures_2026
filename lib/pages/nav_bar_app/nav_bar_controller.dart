import 'package:flutter/material.dart';
import 'package:flutter_lectures/pages/nav_bar_app/favorite_page.dart';
import 'package:flutter_lectures/pages/nav_bar_app/main_page.dart';
import 'package:flutter_lectures/pages/nav_bar_app/notifications_page.dart';
import 'package:flutter_lectures/pages/nav_bar_app/settings_page.dart';

class NavBarController extends ChangeNotifier {
  List<Widget> pages = [
    MainPage(),
    FavoritePage(),
    NotificationsPage(),
    SettingsPage(),
  ];

  int current = 0;

  changePage(value) {
    current = value;
    notifyListeners();
  }
}
