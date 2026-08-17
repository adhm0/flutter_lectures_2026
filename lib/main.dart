import 'package:flutter/material.dart';
import 'package:flutter_lectures/pages/counter_provider/home.dart';
import 'package:flutter_lectures/pages/nav_bar_app/nav_bar_page.dart';


void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: NavBarPage());
  }
}


