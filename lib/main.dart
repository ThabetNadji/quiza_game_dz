//import 'package:firebase_crashlytics/firebase_crashlytics.dart';
// ignore_for_file: unnecessary_new

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'Model/users.dart';
import 'View/ad_helper/coinsController.dart';
import 'main/theme.dart';
import 'Controller/GetConroller.dart';
import 'View/ad_helper/AppOpenAdManager.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:provider/provider.dart';
import 'package:animated_splash_screen/animated_splash_screen.dart';
//import 'theme.dart';
import 'main/myhomePage.dart';
import 'package:quiz_game_dz/View/Quiz/userGlobal.dart' as userGlobal;
//import 'ad_helper/AppLifecycleReactor.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await MobileAds.instance.initialize();
  await Firebase.initializeApp();
  SharedPreferences.getInstance().then((prefs) async {
    //var isDarkTheme = prefs.getBool("darkTheme") ?? true;
    bool? setIsLoginWithGoogle = prefs.getBool('setIsLoginWithGoogle');
    userGlobal.isLoginWithGoogle = setIsLoginWithGoogle;
    if (setIsLoginWithGoogle == true) {
      // get user ifno
      String? userId = prefs.getString('emailToCheck');
      String? userName = prefs.getString('name');
      String? userPhoto = prefs.getString('photoUrl');
      int? userScore = prefs.getInt('score'); //score shoud converted, int

      // create a new user and full userGlobal info
      users _user = users();
      _user.setUserID(userId!);
      _user.setUserName(userName!);
      _user.setPhotoUrl(userPhoto!);
      _user.setScore(userScore!);
      //
      userGlobal.setUserInfo(_user);
    }
    return runApp(MultiProvider(
      providers: [
        ChangeNotifierProvider<ThemeProvider>(
          create: (BuildContext context) => ThemeProvider(true),
        ),
      ],
      child: MyEduApp(),
    ));
  });
}

class MyEduApp extends StatefulWidget {
  @override
  _MyEduAppState createState() => _MyEduAppState();
}

class _MyEduAppState extends State<MyEduApp> with WidgetsBindingObserver {
  //  <------- begin

  AppOpenAdManager appOpenAdManager = AppOpenAdManager();
  bool isPaused = false;

  @override
  void initState() {
    super.initState();
    appOpenAdManager.loadAd();
    appOpenAdManager.showAdIfAvailable();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    WidgetsBinding.instance.removeObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // TODO: implement didChangeAppLifecycleState
    super.didChangeAppLifecycleState(state);
    if (state == AppLifecycleState.paused) {
      isPaused = true;
    }
    if (state == AppLifecycleState.resumed && isPaused) {
      print("Resumed==========================");
      appOpenAdManager.showAdIfAvailable();
      isPaused = false;
    }
  } //  <------- end app open ads

  @override
  Widget build(BuildContext context) {
    Get.put(GetController);
    //Get.put(HomePageController());

    Widget mainWidget = new MediaQuery(
        data: const MediaQueryData(),
        child: Consumer<ThemeProvider>(
          builder: (context, value, child) {
            return new GetMaterialApp(
                debugShowCheckedModeBanner: false,
                theme: value.darkTheme,
                home: AnimatedSplashScreen.withScreenFunction(
                  splashIconSize: 130,
                  splash: "assets/images/CustomSplashLogo.png",
                  screenFunction: () async {
                    return HomePage();
                  },
                  backgroundColor: const Color.fromARGB(255, 0, 0, 0),
                  splashTransition: SplashTransition.scaleTransition,
                  duration: 3,
                  //pageTransitionType: PageTransitionType.downToUp,
                ));
          },
        ));
    return mainWidget;
  }
}
