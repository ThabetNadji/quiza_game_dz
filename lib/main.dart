import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:quiz_game_dz/Controller/GetSounds.dart';
import 'package:quiz_game_dz/design_system/ios_theme.dart';
import 'Model/users.dart';
import 'main/theme.dart';
import 'Controller/GetConroller.dart';
import 'View/ad_helper/AppOpenAdManager.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:provider/provider.dart';
//import 'theme.dart';
import 'main/myhomePage.dart';
import 'package:quiz_game_dz/Services/quizServices.dart';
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
    
    // Fetch current season and set it globally
    try {
      final quizServices _qs = quizServices();
      final seasonRaw = await _qs.getSeason();
      if (seasonRaw != null) {
        String s = seasonRaw.toString();
        // Format e.g. "20212022" -> "2021-2022"
        if (s.length == 8) {
          userGlobal.setSeason("${s.substring(0, 4)}-${s.substring(4, 8)}");
        } else {
          userGlobal.setSeason(s);
        }
      } else {
        userGlobal.setSeason('2021-2022'); // Fallback
      }
    } catch (e) {
      userGlobal.setSeason('2021-2022'); // Fallback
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
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        systemNavigationBarColor: Colors.transparent));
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
    Get.put(GetSounds);

    return CupertinoApp(
      debugShowCheckedModeBanner: false,
      localizationsDelegates: const [
        DefaultMaterialLocalizations.delegate,
        DefaultCupertinoLocalizations.delegate,
        DefaultWidgetsLocalizations.delegate,
      ],
      theme: const CupertinoThemeData(
        primaryColor: IOSTheme.mainColor,
        brightness: Brightness.dark,
      ),
      home: HomePage(),
    );
  }
}
