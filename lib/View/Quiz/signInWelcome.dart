// ignore: camel_case_types
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:quiz_game_dz/Model/users.dart';
import 'package:quiz_game_dz/Services/quizServices.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../ad_helper/interstitialAds.dart';
import 'GoogleSingInApi.dart';
import 'quizIndex.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';

import 'NetworkCheck.dart';
import 'userGlobal.dart' as userGlobal;

// ignore: camel_case_types
class signInWelcome extends StatefulWidget {
  signInWelcome();
  @override
  login_pageWidgetState createState() => login_pageWidgetState();
}

// ignore: camel_case_types
class login_pageWidgetState extends State<signInWelcome> {
  // Obtain shared preferences.

  // set ads
  @override
  void initState() {
    super.initState();
  }

  void showAlertDialog(context) {
    showDialog(
        context: context,
        builder: (context) => AlertDialog(
              content: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Flexible(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        const Icon(
                          Icons.warning,
                          size: 31,
                          color: Colors.green,
                        ),
                        const Text(
                            textDirection: TextDirection.rtl,
                            "\n خاصية تسجيل الدخول باستخدام فيسبوك غير متوفرة الآن، سيتم إضافتها في النسخ القادمة من التطبيق،  بدلا من ذلك استخدم تسجيل الدخول بإستخدام حساب غوغل.",
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 11,
                                fontFamily: 'Kufi',
                                fontWeight: FontWeight.bold)),
                        Container(
                          width: 0.0,
                          height: 10.0,
                        ),
                        const Center(
                          child: Text('بالتوفيق',
                              style: TextStyle(
                                  color: Colors.green,
                                  fontSize: 11,
                                  fontFamily: 'Kufi',
                                  fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ));
  }

  // and set ads
  NetworkCheck networkChecker = NetworkCheck();
  late String emailToCheck;
  final quizServices _quizServices = quizServices();
  // ignore: prefer_typing_uninitialized_variables
  var accessToken;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text('Bem Quiz Dz'),
        ),
        body: Container(
          alignment: Alignment.topCenter,
          child: Center(
            child: Column(
              // mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  height: 180,
                  width: 180,
                  decoration: const BoxDecoration(
                      image: DecorationImage(
                    alignment: Alignment.center,
                    image: AssetImage(
                      'assets/images/CustomSplashLogo.png',
                    ),
                    //fit: BoxFit.none,
                  )),
                ),
                const SizedBox(
                  height: 20,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Center(
                        child: Text(
                            ' مرحبا ،قم بتسجيل الدخول باستخدام حسابك غوغل أو فيسبوك',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 13.0,
                              //color: Colors.orange,
                              fontFamily: 'Kufi',
                            )))
                  ],
                ),
                const SizedBox(
                  height: 30,
                ),
                // intenet verification
                FutureBuilder(
                  future: networkChecker.isInternet(),
                  builder: (context, snapshot) {
                    if (snapshot.hasData) {
                      if (snapshot.data.toString() == 'true') {
                        // snapshot.data.toString() == true and there is an internet connection
                        return Column(
                          children: <Widget>[
                            //googleSingIn
                            InkWell(
                              onTap: () {
                                FutureBuilder(
                                  future: googleSingIn(context),
                                  builder: (context, snapshot) {
                                    if (snapshot.hasData) {
                                      googleSingIn(context);
                                      return const Text('every thing is ok');
                                    } else {
                                      return const Text(
                                          'something went wrong ...');
                                    }
                                  },
                                );
                                //googleSingIn(context);
                              },
                              child: Ink(
                                color: Color(0xFF397AF3),
                                child: Padding(
                                  padding: EdgeInsets.all(6),
                                  child: Wrap(
                                    crossAxisAlignment:
                                        WrapCrossAlignment.center,
                                    children: [
                                      Tab(
                                        icon: Image.asset(
                                            'assets/images/google_image.png'),
                                      ), // <-- Use 'Image.asset(...)' here
                                      const SizedBox(width: 12),
                                      const Text(
                                          '      Sign in with Google   '),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            // add connection verification ?
                            //facebookSignin
                            InkWell(
                              onTap: () async {
                                showAlertDialog(context);
                                
                              },
                              child: Ink(
                                color: Color(0xFF3c599f),
                                child: Padding(
                                  padding: EdgeInsets.all(6),
                                  child: Wrap(
                                    crossAxisAlignment:
                                        WrapCrossAlignment.center,
                                    children: [
                                      Tab(
                                        icon: Image.asset(
                                            'assets/images/facebook_image.jpeg'),
                                      ), // <-- Use 'Image.asset(...)' here
                                      const SizedBox(width: 12),
                                      const Text('Sign in with Facebook'),
                                    ],
                                  ),
                                ),
                              ),
                            )
                          ],
                        );
                      } else {
                        // snapshot.data.toString() == false  ---> no internet connection
                        return const Text(
                          'لا يوجد إتصال بالأنترنت',
                          style: TextStyle(
                              fontFamily: 'Kufi',
                              fontWeight: FontWeight.bold,
                              fontSize: 11,
                              color: Colors.orange),
                        );
                      }
                    } else {
                      // snapshot.data == null ---> wait wait
                      return Center(
                          child: Column(
                        children: [
                          const CupertinoActivityIndicator(),
                          const SizedBox(
                            height: 30,
                          ),
                          Text('... إنتظر قليلا ',
                              // ignore: prefer_const_constructors, unnecessary_new
                              style: new TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 13.0,
                                color: Colors.orange,
                                fontFamily: 'Kufi',
                              )),
                        ],
                      ));
                    }
                  },
                ),
              ],
            ),
          ),
        ));
  }

// google loing
  googleSingIn(context) async {
    final prefs = await SharedPreferences.getInstance();
    final googleUser = await GoogleSingInApi.login();
    emailToCheck = googleUser!.email;
    Future googleFutureResult = _quizServices.userIsExist(emailToCheck); //myAPI

    userChecked(
        googleFutureResult,
        googleUser.displayName,
        googleUser.photoUrl,
        context,
        'googleLogin'); // --> to decide to save or not to save the user

    await prefs.setBool('setIsLoginWithGoogle', true);
  }

// facebook login
  facebookSignin(context) async {
    FacebookAuth.instance
        .login(permissions: ['public_profile', 'email']).then((userData) {
      FacebookAuth.instance.getUserData().then((userData) {
        setState(() {
          // 1- process to extract pictureURL
          Map<String, dynamic> picture;
          picture = userData['picture'];
          Map<String, dynamic> dataPicture;
          dataPicture = picture['data'];
          String facebookPictureUrl = dataPicture['url'];
          String facebookUserName = userData['name'];

          if (userData['email'] != null) {
            emailToCheck = userData['email'];
            print('email not null');
            Future facebookFutureResult =
                _quizServices.userIsExist(emailToCheck);
            userChecked(facebookFutureResult, facebookUserName,
                facebookPictureUrl, context, 'facebook');
          } else {
            emailToCheck = userData['id'];
            print('email is null');
            Future facebookFutureResult =
                _quizServices.userIsExist(emailToCheck);
            userChecked(facebookFutureResult, facebookUserName,
                facebookPictureUrl, context, 'facebook');
          }
        });
      });
    });

    userGlobal.setIsLoginWithFacebook(true);
  }

// function to check if user is already exist in the database or not
// in oreder to call the API to add it into to the database
  Future<void> userChecked(Future<dynamic> futureResult, String? name,
      String? photoUrl, context, String? param) async {
    final prefs = await SharedPreferences.getInstance();
    futureResult.then((result) {
      users us0 = users();
      // prepare user info
      us0.setUserID(emailToCheck); // email or semething else
      us0.setUserName(name!); // userName
      us0.setPhotoUrl(photoUrl); // photoUrl
      us0.setScore(result.getScore()); // score

      // if the user dont lougout from his acount the next time when he open the app he dont need to pass by login procees
      userGlobal.setIsLoginWithGoogle(true);
      userGlobal.setUserInfo(us0);
      if (param == 'googleLogin') {
        prefs.setString('emailToCheck', emailToCheck);
        prefs.setString('name', name);
        prefs.setInt('score', result.getScore());
        prefs.setString('photoUrl', photoUrl.toString());
      } // the end

      //user dont exist in the database, so you need to add it
      if (result.getUserID() == 'nullID') {
        _quizServices.addNewUser(us0.getUserID(), us0.getUserName()); //saveUser
      }
      Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => quizIndex(us0)));
    });
  }
}
