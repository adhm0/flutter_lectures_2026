import 'package:flutter/material.dart';
import 'package:flutter_lectures/pages/nav_bar_app/nav_bar_controller.dart';
import 'package:provider/provider.dart';

class NavBarPage extends StatelessWidget {
  NavBarPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => NavBarController(),
      child: Consumer<NavBarController>(
        builder: (context, value, child) {
          return Scaffold(
            appBar: AppBar(
              title: Text('Lecture 7'),
              backgroundColor: Colors.indigo.shade200,
            ),
            body: value.pages[value.current],

            bottomNavigationBar: BottomNavigationBar(
              onTap: (value) {
                context.read<NavBarController>().changePage(value);
              },
              selectedItemColor: Colors.indigo,
              unselectedItemColor: Colors.grey.shade500,
              currentIndex: value.current,
              showSelectedLabels: true,
              type: BottomNavigationBarType.fixed,
              showUnselectedLabels: false,
              items: [
                BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Main'),
                BottomNavigationBarItem(
                  icon: Icon(Icons.favorite_border_outlined),
                  label: 'Favorites',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.notifications_active_outlined),
                  label: 'Notifications',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.settings),
                  label: 'Settings',
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
