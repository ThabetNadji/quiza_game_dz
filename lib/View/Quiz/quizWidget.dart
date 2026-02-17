import 'dart:math';

import 'package:audioplayers/audioplayers.dart';
import 'package:back_button_interceptor/back_button_interceptor.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_custom_clippers/flutter_custom_clippers.dart';
import 'package:quiz_game_dz/Model/question.dart';
import 'package:quiz_game_dz/Model/userDetails.dart';
import 'package:quiz_game_dz/Model/userInwser.dart';
import 'package:quiz_game_dz/View/Quiz/resultWidget.dart';
import 'package:quiz_game_dz/View/Quiz/showResultWidget.dart';
import 'package:page_view_indicators/circle_page_indicator.dart';

import '../../main/CurvePainter.dart';
import 'BorderPainter.dart';
import 'NetworkCheck.dart';
import 'HexagonPainter.dart';
import 'userGlobal.dart' as userGlobal;

// ignore: camel_case_types
class quizWidget extends StatefulWidget {
  // ignore: unused_field
  late question _qeuestion = question();
  late List<question> listQuiz = [];
  late userDetails userDet;
  late int userRepNum;
  late int questionNumberInList;
  late bool firtQuestion;

  // ignore: no_leading_underscores_for_local_identifiers
  quizWidget(List<question> q, userDetails _user, bool _firtQuestion,
      {super.key}) {
    listQuiz = q;
    userDet = _user;
    firtQuestion = _firtQuestion;
    //this.questionNumberInList = x;
  }
  @override
  // ignore: library_private_types_in_public_api
  _quizWidgetState createState() => _quizWidgetState();
}

// ignore: camel_case_types
class _quizWidgetState extends State<quizWidget> {
  String uInwser = ' ';
  int score = 0;
  bool isRep = false;
  List<String> _currenctList = <String>[];
  NetworkCheck networkCheck = NetworkCheck();

  bool isPlay = true;
  @override
  void initState() {
    _currenctList.add(widget.listQuiz[0].rep1);
    _currenctList.add(widget.listQuiz[0].rep2);
    _currenctList.add(widget.listQuiz[0].rep3);
    _currenctList.add(widget.listQuiz[0].rep4);
    if (widget.firtQuestion) {
      userGlobal.initAudio();
      userGlobal.playAudio();
    }
    BackButtonInterceptor.add(myInterceptor);
    super.initState();
  }

  bool myInterceptor(bool stopDefaultButtonEvent, RouteInfo info) {
    info.currentRoute(context);
    if (isPlay) {
      userGlobal.pauseAudio();
      //player.pause();
      print('paluer is paused ...');
    }
    Navigator.pop(context);
    return true;
  }

  bool xVal = false;
  int selectedIndex = 99;
  @override
  Widget build(BuildContext context) {
    int questionNumber = 11 - widget.listQuiz.length;
    String _questionNumber = questionNumber.toString();

    // 1* clean userAnwserList and set uesrScore to 0
    if (questionNumber == 1) {
      List<userInwser> userInwserList = <userInwser>[];
      userGlobal.setUserInwserList(userInwserList); // and clean
      widget.userDet.setScore(0);
      print('list anwser is cleand ...');
    }

    final _currentPageNotifier =
        ValueNotifier<int>(int.parse(_questionNumber) - 1);

    return Scaffold(
      /*appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0.0,
      ),*/
      body: Container(
          height: MediaQuery.of(context).size.height,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/images/hww3.jpg"),
              //fit: BoxFit.none,
              fit: BoxFit.fitWidth,
            ),
          ),
          child: SingleChildScrollView(
            physics: const ScrollPhysics(),
            child: Stack(
              children: [
                // Column(children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const SizedBox(
                      height: 120,
                    ),
                    Expanded(
                        child: Align(
                      alignment: Alignment.centerLeft,
                      child: InkWell(
                        onTap: () {
                          try {
                            if (isPlay) {
                              userGlobal.pauseAudio();
                              //player.pause();
                              print('paluer is paused ...');
                            }
                            //_interstitlaAds.interstitialAd?.show();
                          } catch (ex) {}
                          Navigator.pop(context);
                        },
                        child: Icon(
                          size: MediaQuery.of(context).size.height * 0.03,
                          Icons.arrow_back_ios,
                          color: Colors.white,
                        ),
                      ),
                    )),
                    Expanded(
                        child: Align(
                      alignment: Alignment.center,
                      child: Text('$_questionNumber/10  سؤال  ',
                          style: TextStyle(
                              fontSize:
                                  MediaQuery.of(context).size.height * 0.015,
                              //  color: Colors.orange,
                              fontFamily: 'Kufi',
                              fontWeight: FontWeight.bold)),
                    )),
                    Expanded(
                        child: Align(
                      alignment: Alignment.centerRight,
                      child: ElevatedButton.icon(
                        icon: const Icon(
                          Icons.volume_up,
                          color: Colors.white,
                          size: 30.0,
                        ),
                        label: const Text(' On/Off'),
                        onPressed: () {
                          if (isPlay) {
                            userGlobal.pauseAudio();
                            //player.pause();
                            isPlay = false;
                          } else {
                            userGlobal.resumeAudio();
                            //player.resume();
                            isPlay = true;
                          }
                          //player.load(
                          //  "music/who-will-win-the-million-sound.mp3");
                        },
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange),
                      ),
                    ))
                  ],
                ),
                Column(
                  children: [
                    const SizedBox(
                      height: 120,
                    ),
                    // page Indicator container
                    Column(
                      children: [
                        CirclePageIndicator(
                          size: 15,
                          dotColor: Color.fromARGB(255, 68, 67, 67),
                          selectedDotColor: Colors.orange,
                          itemCount: 10,
                          currentPageNotifier: _currentPageNotifier,
                        ),
                        const SizedBox(
                          height: 15,
                        ),
                        /*CustomPaint(
                          size: const Size(200, 3),
                          painter: CurvePainter(),
                        ),*/
                        const SizedBox(
                          height: 10,
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    // question container
                    Container(
                      height: MediaQuery.of(context).size.height * 0.17, //150
                      decoration: const BoxDecoration(
                        //color: Color.fromARGB(121, 70, 90, 110),
                        //color: Color.fromARGB(0, 70, 90, 110),
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Color.fromARGB(255, 3, 33, 84),
                            Color.fromARGB(255, 1, 8, 66),
                            Color.fromARGB(255, 3, 33, 84),
                          ], // Define your gradient colors here
                        ),
                        border: Border(
                          top: BorderSide(
                              width: 2.0, color: Colors.white), // Top border
                          bottom: BorderSide(
                              width: 2.0, color: Colors.white), // Bottom border
                        ),
                      ),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.vertical,
                        child: Container(
                          padding: const EdgeInsets.all(4.0),
                          decoration: const BoxDecoration(),
                          child: Center(
                            child: Text(widget.listQuiz[0].questionText,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    fontSize:
                                        MediaQuery.of(context).size.height *
                                            0.025,
                                    color: Colors.white,
                                    fontFamily: 'Kufi',
                                    fontWeight: FontWeight.bold)),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 25,
                    ),
                    ListView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: _currenctList.length,
                      itemBuilder: (context, index) {
                        return Card(
                            elevation: 10,
                            color: selectedIndex == index && xVal == true
                                ? const Color.fromARGB(0, 70, 90, 110)
                                : const Color.fromARGB(0, 70, 90, 110),
                            // margin: EdgeInsets.symmetric(vertical: 6),
                            child: Container(
                              //width: 70,
                              height: MediaQuery.of(context).size.height * 0.1,
                              child: CustomPaint(
                                painter: HexagonPainter(),
                                foregroundPainter: BorderPainter(),
                                child: CheckboxListTile(
                                  contentPadding: const EdgeInsets.all(4),
                                  checkboxShape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10)),
                                  //tileColor: Color.fromARGB(202, 51, 42, 217),
                                  checkColor: Colors.orange,
                                  tileColor:
                                      const Color.fromARGB(0, 249, 249, 249),
                                  activeColor: Colors.orange,
                                  title: Text(_currenctList[index],
                                      textDirection: TextDirection.rtl,
                                      style: TextStyle(
                                          fontSize: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.02,
                                          fontFamily: 'Kufi',
                                          fontWeight: FontWeight.bold)), //txt
                                  value: selectedIndex == index &&
                                      xVal == true, // isChecked?
                                  selected:
                                      selectedIndex == index && xVal == true,
                                  onChanged: (val) {
                                    setState(() {
                                      selectedIndex = index;
                                      xVal = val!;
                                      //
                                      isRep = val;
                                      if (val == true) {
                                        widget.userRepNum = index; //r
                                        // usr rep or not
                                        uInwser = _currenctList[index];
                                      } else {
                                        widget.userRepNum = -1; //wrng
                                        // usr rep or not
                                        uInwser = '';
                                      }
                                    });
                                  },
                                ),
                              ),
                            ));
                      },
                    ),
                    const SizedBox(
                      height: 25,
                    ),
                    CustomPaint(
                      size: const Size(200, 3),
                      painter: CurvePainter(),
                    ),
                    const SizedBox(
                      height: 15,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ElevatedButton(
                          // color: Colors.green,
                          style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(2.0),
                              )),
                          child: Column(
                            children: const [
                              Text('السؤال التالي',
                                  style: TextStyle(
                                      fontSize: 15.0,
                                      //color: Colors.white70,
                                      fontFamily: 'Kufi',
                                      fontWeight: FontWeight.bold))
                            ],
                          ),
                          onPressed: () {
                            //// 1 / first of all we have to save user anwser in a list of userIwnser Model
                            userInwser uIn;
                            quizWidget _quizWidget = quizWidget(
                                widget.listQuiz, widget.userDet, false);
                            // fetch the correct inwsert text
                            if (widget.listQuiz[0].correctRepNum == 1) {
                              uIn = userInwser(widget.listQuiz[0].questionText,
                                  uInwser, widget.listQuiz[0].rep1);
                            } else {
                              if (widget.listQuiz[0].correctRepNum == 2) {
                                uIn = userInwser(
                                    widget.listQuiz[0].questionText,
                                    uInwser,
                                    widget.listQuiz[0].rep2);
                              } else {
                                if (widget.listQuiz[0].correctRepNum == 3) {
                                  uIn = userInwser(
                                      widget.listQuiz[0].questionText,
                                      uInwser,
                                      widget.listQuiz[0].rep3);
                                } else {
                                  uIn = userInwser(
                                      widget.listQuiz[0].questionText,
                                      uInwser,
                                      widget.listQuiz[0].rep4);
                                }
                              }
                            }
                            userGlobal.addNewAnwser(uIn);
                            // 2- secend step is to check user inwser it true or false to count the score
                            // check if the use choise an anwser or let it null
                            if (isRep == true) {
                              // check if the user choice the correct anwser num
                              if (widget.listQuiz[0].correctRepNum ==
                                  widget.userRepNum + 1) {
                                widget.userDet
                                    .setScore(widget.userDet.getScore() + 2);
                              } else {
                                if (widget.listQuiz[0].correctRepNum !=
                                    widget.userRepNum + 1) {
                                  widget.userDet
                                      .setScore(widget.userDet.getScore() - 0);
                                }
                              }
                            } else {
                              // in case user dont choise any rep
                            }
                            widget.listQuiz.removeAt(0);
                            // check if its still a questions
                            if (widget.listQuiz.length > 0) {
                              Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                      builder: (BuildContext context) =>
                                          (_quizWidget)));
                            } else {
                              // 3- finally create list of widget contient textQustion, userRep and correctInwser to show the result
                              if (isPlay) {
                                //player.pause();
                                userGlobal.pauseAudio();
                                isPlay = false;
                                //print('palyer is paused');
                              }
                              resultWidget showResult;
                              List<resultWidget> _showResultList =
                                  <resultWidget>[];

                              for (int i = 0;
                                  i < userGlobal.getUserInwserList().length;
                                  i++) {
                                showResult = resultWidget(
                                    userGlobal
                                        .getUserInwserList()[i]
                                        .questionText,
                                    userGlobal
                                        .getUserInwserList()[i]
                                        .userInwserQuestion,
                                    userGlobal
                                        .getUserInwserList()[i]
                                        .correInwser);
                                _showResultList.add(showResult);
                              }
                              // clean globalUserIwserList
                              showResultWidget srw = showResultWidget(
                                  _showResultList, widget.userDet.getScore());

                              Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                      builder: (BuildContext context) =>
                                          (srw)));
                              List<userInwser> userInwserList = <userInwser>[];
                              userGlobal.setUserInwserList(userInwserList);
                            }
                          },
                        ),
                        //Text('    '),
                      ],
                    ),
                  ],
                )
              ],
            ),
          )),
    );
  }
}
