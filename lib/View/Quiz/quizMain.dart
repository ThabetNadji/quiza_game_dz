import 'package:flutter/material.dart';
import 'package:quiz_game_dz/View/Quiz/quizIndex.dart';
import 'package:quiz_game_dz/View/Quiz/signInWelcome.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'userGlobal.dart' as userGlobal;

// ignore: must_be_immutable
class quizMain extends StatefulWidget {
  late String image, textDetail, textButton, year, level;

  quizMain(this.image, this.textDetail, this.textButton);
  @override
  _quizMainWidgetState createState() => _quizMainWidgetState();
}

// ignore: camel_case_types
class _quizMainWidgetState extends State<quizMain> {
  //interstitialADS2 _interstitlaAds2 = interstitialADS2();
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Container(
        height: MediaQuery.of(context).size.height * 0.28, //165, //235,
        width: MediaQuery.of(context).size.width * 0.9, //310,

        decoration: BoxDecoration(
          image: DecorationImage(
            alignment: Alignment.centerLeft,
            image: AssetImage(
              widget.image,
            ),
            //fit: BoxFit.none,
          ),
          color: const Color.fromARGB(199, 0, 0, 0),
          border: Border.all(
              width: 3, color: const Color.fromARGB(179, 37, 37, 37)),
          borderRadius: BorderRadius.circular(7), //border corner radius
        ),
        child: Column(
          children: <Widget>[
            Align(
              alignment: Alignment.topRight,
              child: Padding(
                  padding: const EdgeInsets.only(
                    left: 7.0,
                    right: 7.0,
                  ),
                  child: Text(widget.textDetail,
                      textDirection: TextDirection.rtl,
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: MediaQuery.of(context).size.height * 0.02,
                          fontFamily: 'Kufi',
                          fontWeight: FontWeight.bold))),
            ),
            const Spacer(),
            Align(
                alignment: Alignment.bottomRight,
                child: Row(
                  children: [
                    const Spacer(),
                    Column(
                      children: [
                        const SizedBox(
                          height: 51,
                        ),
                        InkWell(
                          onTap: () {
                            // && userGlobal.getUserInfo().getUserID() != '/'
                            if ((userGlobal.isLoginWithGoogle == true)) {
                              // --------> go directly to welcome page
                              quizIndex logedInPage =
                                  quizIndex(userGlobal.getUserInfo());
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (BuildContext context) =>
                                          logedInPage));
                            } else {
                              // --------> go to signing page
                              signInWelcome signInWelcome_ = signInWelcome();
                              // ignore: avoid_print
                              print(
                                  'null user so you need to intialise a new one ...');
                              // ignore: avoid_print
                              print('new user initiliasation process ...');
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (BuildContext context) =>
                                          signInWelcome_));
                            }
                          },
                          child: Ink(
                            child: RichText(
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                      text: ' Bem Quiz Dz ',
                                      style: TextStyle(
                                          color: Colors.green,
                                          fontSize: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.025, //15,
                                          fontFamily: 'Kufi',
                                          fontWeight: FontWeight.bold)),
                                  WidgetSpan(
                                    child: Icon(
                                      Icons.keyboard_arrow_right,
                                      size: MediaQuery.of(context).size.height *
                                          0.03,
                                      color: Colors.green,
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ))
          ],
        ),
      ),
    );
  }
}
