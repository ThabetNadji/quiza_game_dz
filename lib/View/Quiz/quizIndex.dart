import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:quiz_game_dz/Model/users.dart';
import 'package:quiz_game_dz/View/Quiz/MyProfile.dart';
import 'package:quiz_game_dz/View/Quiz/quizHome.dart';
import 'package:quiz_game_dz/View/Quiz/statistic.dart';
import 'package:quiz_game_dz/design_system/ios_theme.dart';

// ignore: must_be_immutable
class quizIndex extends StatefulWidget {
  late users user;
  
  quizIndex(users u, {super.key}) {
    this.user = u;
  }

  @override
  _LoggedInPageState createState() => _LoggedInPageState();
}

class _LoggedInPageState extends State<quizIndex> {
  int _selectedIndex = 1;
  
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final brightness = CupertinoTheme.brightnessOf(context);
    final isDark = brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? IOSTheme.darkBackground : IOSTheme.lightBackground,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: isDark 
            ? IOSTheme.darkCardBackground.withOpacity(0.8) 
            : CupertinoColors.white.withOpacity(0.8),
        elevation: 0,
        title: Text("Bem Quiz Dz",
            style: TextStyle(
                fontFamily: 'Kufi',
                color: isDark ? Colors.white : Colors.black, // Ensure text is visible
                fontSize: 19)),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: CircleAvatar(
              radius: 18,
              backgroundImage: NetworkImage(widget.user.getPhotoUrl()),
            ),
          )
        ],
        iconTheme: IconThemeData(color: isDark ? Colors.white : Colors.black),
      ),
      body: getBody(),
      bottomNavigationBar: _showBottomNav(isDark),
    );
  }

  Widget getBody() {
    Widget profile = MyProfile(widget.user);
    Widget rank_ = Statistic();
    Widget _quizHome = quizHome();
    if (_selectedIndex == 0) {
      return rank_;
    } else if (_selectedIndex == 1) {
      return _quizHome;
    } else {
      return profile;
    }
  }

  Widget _showBottomNav(bool isDark) {
    return BottomNavigationBar(
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.leaderboard),
          activeIcon: Icon(Icons.leaderboard, size: 30),
          label: 'إحصائيات',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.school_sharp),
          activeIcon: Icon(Icons.school_sharp, size: 30),
          label: 'القسم',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.account_circle),
          activeIcon: Icon(Icons.account_circle, size: 30),
          label: 'ملفي',
        )
      ],
      currentIndex: _selectedIndex,
      backgroundColor: isDark 
          ? IOSTheme.darkCardBackground.withOpacity(0.8) 
          : CupertinoColors.white.withOpacity(0.8),
        selectedItemColor: CupertinoColors.systemOrange,
      unselectedItemColor: CupertinoColors.systemGrey,
      selectedLabelStyle: const TextStyle(fontFamily: 'Kufi'),
      unselectedLabelStyle: const TextStyle(fontFamily: 'Kufi'),
      onTap: _onTap,
      elevation: 0,
       type: BottomNavigationBarType.fixed,
    );
  }

  void _onTap(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }
}
