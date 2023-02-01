import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:quiz_game_dz/Model/users.dart';
import 'package:quiz_game_dz/View/Quiz/MyProfile.dart';
import 'package:quiz_game_dz/View/Quiz/quizHome.dart';
import 'package:quiz_game_dz/View/Quiz/statistic.dart';

// ignore: must_be_immutable
class quizIndex extends StatefulWidget {
  late users user;
  late String tesx;
  quizIndex(users u) {
    // try to remove type name of the parameter
    this.user = u;
  }

  @override
  _LoggedInPageState createState() => _LoggedInPageState();
}

class _LoggedInPageState extends State<quizIndex> {
  @override
  void initState() {
    super.initState();
  }

  // and set ads
  int _selectedIndex = 1;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Bem Quiz Dz",
            style: TextStyle(
                color: Colors.white,
                fontSize: MediaQuery.of(context).size.height * 0.025)),
        actions: [
          CircleAvatar(
            radius: 20,
            backgroundImage: NetworkImage(widget.user.getPhotoUrl()),
          )
        ],
      ),
      body: getBody(),
      bottomNavigationBar: _showBottomNav(),
    );
  }

  Widget getBody() {
    Widget profile = MyProfile(widget.user);
    Widget rank_ = statistic();
    Widget _quizHome = quizHome();
    if (_selectedIndex == 0) {
      //return _quizHome;
      return rank_;
    } else if (_selectedIndex == 1) {
      //return rank_;
      return _quizHome;
    } else {
      return profile;
    }
  }

  Widget _showBottomNav() {
    return BottomNavigationBar(
      items: const [
        BottomNavigationBarItem(
          //icon: Icon(Icons.school_sharp),
          icon: Icon(Icons.leaderboard),
          activeIcon: Icon(Icons.leaderboard, size: 50),
          label: 'إحصائيات',
        ),
        BottomNavigationBarItem(
          //icon: Icon(Icons.leaderboard),
          icon: Icon(Icons.school_sharp),
          activeIcon: Icon(Icons.school_sharp, size: 50),
          label: 'القسم',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.account_circle),
          activeIcon: Icon(Icons.account_circle, size: 50),
          label: 'ملفي',
        )
      ],
      currentIndex: _selectedIndex,
      backgroundColor: const Color.fromARGB(169, 20, 20, 20),
      selectedItemColor: Colors.green,
      unselectedItemColor: Colors.grey,
      onTap: _onTap,
    );
  }

  void _onTap(int index) {
    _selectedIndex = index;
    setState(() {});
  }
}
