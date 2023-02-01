import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
//import 'package:google_sign_in/google_sign_in.dart';
import 'package:quiz_game_dz/Model/question.dart';
import 'package:quiz_game_dz/Model/userDetails.dart';
import 'package:quiz_game_dz/Model/users.dart';
import 'package:quiz_game_dz/Services/quizServices.dart';
import 'package:quiz_game_dz/View/Quiz/quizWidget.dart';
import '../Quiz/userGlobal.dart' as userGlobal;
import '../ad_helper/coinsController.dart';
//import '../ad_helper/interstitialAds.dart';

class letsGoButton extends StatelessWidget {
  late String courseName, trim, examNum;
  //interstitlaAds _interstitlaAds = interstitlaAds();
  final List<question> _listQuestion = <question>[];
  letsGoButton(String c, String t, String e, {super.key}) {
    courseName = c;
    trim = t;
    examNum = e;
  }
  quizServices quizeServe = quizServices();
  final coinsController _coinsController = Get.put(coinsController());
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
                      children: [
                        /*const Icon(
                          FaIcon(FontAwesomeIcons.sackDollar),
                          size: 31,
                          color: Colors.orange,
                        ),*/
                        RichText(
                          textAlign: TextAlign.center,
                          text: const TextSpan(
                            children: [
                              WidgetSpan(
                                child: FaIcon(FontAwesomeIcons.sackXmark,
                                    color: Colors.red),
                              ),
                              TextSpan(text: '\n'),
                              TextSpan(text: '\n'),
                              TextSpan(
                                  text:
                                      " عذرا, ليس لديك القيمة الكافية من العملات لإجتياز هذا الإختبار (10 عملات على الأقل)، قم بالضغط على زر 'عملات إضافية' لجمع أكبر قدر من العملات لتتمكن من إجتياز أكبر عدد من الإختبارات ",
                                  //text: snapshot.data.toString(),

                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 11,
                                      fontFamily: 'Kufi',
                                      fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ),
                        const SizedBox(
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

  @override
  Widget build(BuildContext context) {
    //final coinsController _coinsController = Get.put(coinsController());
    quizeServe.getUserCoins(userGlobal.getUserInfo().getUserID());
    final quizServices _quizService = quizServices();
    return FutureBuilder(
      future: _quizService.getUserCoins(
        userGlobal.getUserInfo().userID.toString(),
      ),
      builder: ((context, snapshot) {
        if (snapshot.hasData) {
          return ElevatedButton(
              style: ElevatedButton.styleFrom(
                primary: const Color.fromARGB(255, 22, 133, 66),
                onPrimary: const Color(0xFF63d471),
              ),
              onPressed: () {
                userGlobal.setExamName(courseName);
                userGlobal.setTrimester(trim);
                userGlobal.setExamNum(examNum);
                List<Map<String, dynamic>> listMap;
                // ignore: non_constant_identifier_names
                question question_;

                int coins_ = int.parse(snapshot.data.toString());
                if (coins_ >= 10) {
                  Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                          builder: (BuildContext context) => FutureBuilder(
                                future: quizeServe.getListQuestion(
                                    examNum, courseName, trim),
                                builder: (context, snapshot) {
                                  if (snapshot.hasData) {
                                    listMap = snapshot.data;
                                    for (int i = 0; i < listMap.length; i++) {
                                      question_ = question();
                                      String questionText =
                                          listMap[i]['questionText'] as String;
                                      String rep1 =
                                          listMap[i]['rep1'] as String;
                                      String rep2 =
                                          listMap[i]['rep2'] as String;
                                      String rep3 =
                                          listMap[i]['rep3'] as String;
                                      String rep4 =
                                          listMap[i]['rep4'] as String;
                                      int correctRepNum =
                                          listMap[i]['correctRepNum'] as int;
                                      question_.set_Question(rep1, rep2, rep3,
                                          rep4, questionText, correctRepNum);
                                      _listQuestion.add(question_);
                                    }
                                    users user;
                                    user = userGlobal.getUserInfo();
                                    userDetails userX = userDetails(
                                        user.getUserName(), user.getUserID());
                                    // ignore: unused_local_variable
                                    quizWidget _quizWidget = quizWidget(
                                      _listQuestion,
                                      userX,
                                    );
                                    return _quizWidget;
                                    //return Text('hello');
                                  } else {
                                    return AlertDialog(
                                      title: Center(
                                        child: Text(
                                          '$examNumالإختبار رقم ',
                                          style: const TextStyle(
                                              fontSize: 17.0,
                                              color: Colors.green,
                                              fontFamily: 'Kufi',
                                              fontWeight: FontWeight.bold),
                                        ),
                                      ),
                                      content: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: <Widget>[
                                          Column(
                                            children: [
                                              const SizedBox(
                                                height: 15,
                                              ),
                                              Center(
                                                  child: Column(
                                                children: const [
                                                  CupertinoActivityIndicator(),
                                                  SizedBox(
                                                    height: 15,
                                                  ),
                                                  Text(
                                                    '... يتم العمل على جلب البيانات  ',
                                                    style: TextStyle(
                                                        fontSize: 10.0,
                                                        color: Colors.orange,
                                                        fontFamily: 'Kufi',
                                                        fontWeight:
                                                            FontWeight.bold),
                                                  ),
                                                ],
                                              ))
                                            ],
                                          )
                                        ],
                                      ),
                                    );
                                  }
                                },
                              )));
                } else {
                  showAlertDialog(context);
                }
              },
              child: Row(
                children: const [
                  Text('إبدأ',
                      style: TextStyle(
                          fontSize: 15.0,
                          color: Colors.white70,
                          fontFamily: 'Kufi',
                          fontWeight: FontWeight.bold))
                ],
              ));
        } else {
          //return cupertino.indi
          return const CupertinoActivityIndicator();
        }
      }),
    );
  }
}
