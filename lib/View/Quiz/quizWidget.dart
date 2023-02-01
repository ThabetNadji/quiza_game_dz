import 'package:flutter/material.dart';
import 'package:quiz_game_dz/Model/question.dart';
import 'package:quiz_game_dz/Model/userDetails.dart';
import 'package:quiz_game_dz/Model/userInwser.dart';
import 'package:quiz_game_dz/View/Quiz/resultWidget.dart';
import 'package:quiz_game_dz/View/Quiz/showResultWidget.dart';
import 'package:page_view_indicators/circle_page_indicator.dart';

import 'NetworkCheck.dart';
import 'userGlobal.dart' as userGlobal;

// ignore: camel_case_types
class quizWidget extends StatefulWidget {
  // ignore: unused_field
  late question _qeuestion = question();
  late List<question> listQuiz = [];
  late userDetails userDet;
  late int userRepNum;
  late int questionNumberInList;

  // ignore: no_leading_underscores_for_local_identifiers
  quizWidget(q, _user) {
    this.listQuiz = q;
    this.userDet = _user;
    //this.questionNumberInList = x;
  }
  @override
  _quizWidgetState createState() => _quizWidgetState();
}

class _quizWidgetState extends State<quizWidget> {
  String uInwser = ' ';
  int score = 0;
  bool isRep = false;
  List<String> _currenctList = <String>[];
  NetworkCheck networkCheck = NetworkCheck();
  @override
  void initState() {
    ///
    _currenctList.add(widget.listQuiz[0].rep1);
    _currenctList.add(widget.listQuiz[0].rep2);
    _currenctList.add(widget.listQuiz[0].rep3);
    _currenctList.add(widget.listQuiz[0].rep4);

    ///
    super.initState();
    //_isChecked = List<bool>.filled(_currenctList.length, false);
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
      appBar: AppBar(
        centerTitle: true,
        title: Text('$_questionNumber/10  سؤال رقم ',
            style: TextStyle(
                fontSize: MediaQuery.of(context).size.height * 0.03,
                //color: Colors.orange,
                fontFamily: 'Kufi',
                fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        physics: ScrollPhysics(),
        child: Stack(
          children: [
            Column(children: [
              Center(
                child: Column(
                  children: [
                    const SizedBox(
                      height: 25,
                    ),
                    // page Indicator container
                    Column(
                      children: [
                        CirclePageIndicator(
                          size: 10,
                          dotColor: const Color.fromARGB(237, 68, 67, 67),
                          selectedDotColor: Colors.green,
                          itemCount: 10,
                          currentPageNotifier: _currentPageNotifier,
                        )
                      ],
                    ),
                    const SizedBox(
                      height: 15,
                    ),
                    // question container
                    Container(
                      height: 105,
                      //height: MediaQuery.of(context).size.height / 4,
                      decoration: BoxDecoration(
                        borderRadius:
                            const BorderRadius.all(Radius.circular(10.0)),
                        boxShadow: [
                          BoxShadow(
                            //color: Colors.grey.withOpacity(0.0),
                            color: Colors.grey.withOpacity(0.2),
                            spreadRadius: 5,
                            blurRadius: 7,
                            offset: Offset(1, 3), // changes position of shadow
                          ),
                        ],
                      ),
                      child: SingleChildScrollView(
                        //scrollDirection: Axis.horizontal,
                        scrollDirection: Axis.vertical,
                        child: Container(
                          padding: const EdgeInsets.all(4.0),
                          decoration: const BoxDecoration(
                            //borderRadius: BorderRadius.circular(8),
                            border: Border(
                              top: BorderSide(
                                color: Colors.orange,
                                width: 3.0,
                              ),
                              bottom: BorderSide(
                                color: Colors.orange,
                                width: 3.0,
                              ),
                            ),
                          ),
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
                    //SingleChildScrollView(child: Column(children: [],),),
                    ListView.builder(
                      // scrollDirection: Axis.vertical,
                      physics: NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: _currenctList.length,
                      itemBuilder: (context, index) {
                        return Card(
                            elevation: 10,
                            color: selectedIndex == index && xVal == true
                                ? Colors.green
                                : Colors.black12,
                            // margin: EdgeInsets.symmetric(vertical: 6),
                            child: Column(
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(7),
                                      border: Border.all(
                                          color:
                                              Color.fromARGB(255, 58, 59, 59))),
                                  child: CheckboxListTile(
                                    contentPadding: EdgeInsets.all(2),
                                    checkColor: Colors.green,
                                    activeColor: Colors.white,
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
                                        print('val?');
                                        print(val);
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
                                )
                              ],
                            ));
                      },
                    ),
                    const SizedBox(
                      height: 25,
                    ),
                    const Divider(
                        height: 20,
                        endIndent: 32,
                        indent: 52,
                        color: Colors.white),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ElevatedButton(
                          // color: Colors.green,
                          style: ElevatedButton.styleFrom(
                              primary: Colors.green,
                              onPrimary: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10.0),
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
                            quizWidget _quizWidget =
                                quizWidget(widget.listQuiz, widget.userDet);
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
                            print('--------------------------------');
                            print('isRep value is -> ');
                            print(isRep);
                            if (isRep == true) {
                              // check if the user choise the correct anwser num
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
                ),
              ),
            ])
          ],
        ),
      ),
    );
  }
}
