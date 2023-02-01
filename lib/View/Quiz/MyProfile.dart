import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:get/get.dart';
import 'package:quiz_game_dz/Model/users.dart';
import 'package:quiz_game_dz/View/Quiz/signInWelcome.dart';
import '../ad_helper/coinsController.dart';
import 'GoogleSingInApi.dart';
import 'userGlobal.dart' as userGlobal;

// ignore: must_be_immutable
class MyProfile extends StatefulWidget {
  late users user;
  MyProfile(u) {
    this.user = u;
  }
  @override
  _MyProfileState createState() => _MyProfileState();
}

class _MyProfileState extends State<MyProfile> {
  // ignore: unused_field
  final coinsController _coinsController = Get.put(coinsController());
  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Profile',
            style: TextStyle(fontSize: 24),
          ),
          const SizedBox(
            height: 32,
          ),
          CircleAvatar(
            radius: 40,
            backgroundImage: NetworkImage(widget.user.getPhotoUrl()),
          ),
          const SizedBox(
            height: 10,
          ),
          Text(
            'Name: ${widget.user.getUserName()}',
            style: TextStyle(
              color: Colors.white,
              fontSize: MediaQuery.of(context).size.height * 0.020,
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          Text(
            'ID: ${widget.user.getUserID()}',
            style: TextStyle(
                color: Colors.white,
                fontSize: MediaQuery.of(context).size.height * 0.020),
          ),
          const SizedBox(
            height: 25,
          ),
          TextButton(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '  تسجيل الخروج  ',
                    style: TextStyle(
                      color: Colors.red, fontWeight: FontWeight.bold,
                      fontSize: MediaQuery.of(context).size.height * 0.03,
                      //color: Colors.orange,
                      fontFamily: 'Kufi',
                    ),
                  ),
                  const Icon(
                    Icons.logout,
                    color: Colors.red,
                  )
                ],
              ),
              onPressed: () async {
                //userGlobal.setUserDetails(null); // logout
                Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (context) => signInWelcome()));
                userGlobal.getUserInfo().setUserID('null');
                _coinsController.initiCoins(); //<-- put coins equal to 0
                _coinsController.initCoinsChanger(true); // open the lock
                // check which acount type user is connected with, facebook or google ?
                if (userGlobal.getIsLoginWithGoogle() == true) {
                  // google acout
                  userGlobal.setIsLoginWithGoogle(false);
                  await GoogleSingInApi.logout();
                  print('is logout from google acout');
                } else {
                  // facebook acout
                  if (userGlobal.getIsLoginWithFacebook() == true) {
                    userGlobal.setIsLoginWithFacebook(false);
                    //userGlobal.setFacebookAccessToken(null);
                    await FacebookAuth.instance.logOut();
                  }
                }
              })
        ],
      ),
    );
  }
}
