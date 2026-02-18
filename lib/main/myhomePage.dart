import 'package:flutter/cupertino.dart';
import 'package:quiz_game_dz/design_system/ios_theme.dart';
import 'contactUs.dart';
import 'myhomePage2.dart';

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CupertinoTabScaffold(
      tabBar: CupertinoTabBar(
        backgroundColor: CupertinoTheme.brightnessOf(context) == Brightness.dark
            ? IOSTheme.bottomNavBackgroundDark.withOpacity(0.8)
            : IOSTheme.bottomNavBackgroundLight.withOpacity(0.8),
        activeColor: CupertinoColors.systemOrange,
        inactiveColor: CupertinoColors.systemGrey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.home),
            label: 'Bem Quiz Game Dz',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.mail),
            label: 'تواصل معنا',
          ),
        ],
      ),
      tabBuilder: (context, index) {
        switch (index) {
          case 0:
            return const HomePage2();
          case 1:
            return contactUs();
          default:
            return const HomePage2();
        }
      },
    );
  }
}
