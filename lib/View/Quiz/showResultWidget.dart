import 'package:back_button_interceptor/back_button_interceptor.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quiz_game_dz/Services/courseNameConvertisor.dart';
import 'package:quiz_game_dz/Services/quizServices.dart';
import 'package:quiz_game_dz/View/Quiz/resultWidget.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import '../ad_helper/coinsController.dart';
import '../ad_helper/interstitialAds.dart';
import 'getNote.dart';
import 'userGlobal.dart' as userGlobal;

// ignore: camel_case_types
class showResultWidget extends StatefulWidget {
  late List<resultWidget> _resultWidget;
  late int scoreExam;

  // ignore: no_leading_underscores_for_local_identifiers
  showResultWidget(listResult, int _score) {
    _resultWidget = listResult;
    scoreExam = _score;
  }

  @override
  State<showResultWidget> createState() => _showResultWidgetState();
}

// ignore: camel_case_types
class _showResultWidgetState extends State<showResultWidget> {
  //final interstitlaAds _interstitlaAds = interstitlaAds();
  final coinsController _coinsController = Get.put(coinsController());

  // set ads
  @override
  void initState() {
    //_quizService.setUserCoins(userGlobal.getUserInfo().userID, -3);
    //_coinsController.incrementCoins(-3); //<---
    BackButtonInterceptor.add(myInterceptor);
    super.initState();
  }

  bool myInterceptor(bool stopDefaultButtonEvent, RouteInfo info) {
    info.currentRoute(context);
    _coinsController.incrementCoins(-6); //<---update coins UI
    print("BACK BUTTON1"); // Do some stuff.
    Navigator.pop(context);
    try {
      //_interstitlaAds.interstitialAd?.show();
    } catch (ex) {
      print('ops...');
      print('something went wrong, ads faild to load ...?');
    }
    return true;
  }

  // and set ads
  @override
  Widget build(BuildContext context) {
    // exam end -> do the necessary => show the result and score, setScoreGlobale and setExam to the db + setCoins(-3)
    quizServices quizService = quizServices();
    courseNameConvertisor converter = courseNameConvertisor();

    //1- set ExamScore and scoreGlobale and save exam schema to database
    // getScoreGlobal
    int scoreGlobal = widget.scoreExam + userGlobal.getUserInfo().getScore();
    // save scoreGlobal in userGlobal for the 3re case if user dont logout
    userGlobal.getUserInfo().setScore(scoreGlobal);
    //upDate score in fb (userID and scoreGlobal)
    quizService.updateScore(userGlobal.getUserInfo().getUserID(), scoreGlobal);
    // getExamSchema and save it to the userExams db
    String userID = userGlobal.getUserInfo().getUserID(); // getUserID
    Future season = quizService.getSeason(); // getSeason
    season.then((result) {
      //getSeason
      String s = result.toString();
      String _season = "${s.substring(0, 4)}-${s.substring(4, 8)}";
      //get CourseName,trimester and examNum
      String courseName = converter.convCourseName(userGlobal.getExamName());
      String trim = converter.convTrim(userGlobal.getTrimester());
      String examNum = userGlobal.getExamNum();
      //setExamSchema
      String _examSchema = '$_season.$courseName.$trim.$examNum';
      //Save Exam
      quizService.saveExam(userID, _examSchema, widget.scoreExam);
    });
    //2- setCoins(-6)
    quizService.setUserCoins(userID, -6);

    getNote _getNote = getNote();
    // ignore: non_constant_identifier_names
    String getNote_ = _getNote.getNoteResult(widget.scoreExam);
    int count = 1;
    return Scaffold(
      appBar: AppBar(
          centerTitle: true,
          title: Text('النتيـجـة',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: MediaQuery.of(context).size.height * 0.02,
                //color: Colors.orange,
                fontFamily: 'Kufi',
              )),
          leading: InkWell(
            onTap: () {
              try {
                _coinsController.incrementCoins(-6); //<--- update coins UI
                //_interstitlaAds.interstitialAd?.show();
              } catch (ex) {
                print('ops...');
                print('something weng wrong, ads faild to load ...?');
              }
              Navigator.pop(context);
            },
            child: const Icon(
              Icons.arrow_back_ios,
              color: Colors.white,
            ),
          )),
      body: SingleChildScrollView(
          child: Stack(
        children: [
          Column(
            children: <Widget>[
              const SizedBox(
                height: 15,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Center(
                    child: Center(
                      child: Text('  الملاحظة : $getNote_',
                          textDirection: TextDirection.rtl,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: MediaQuery.of(context).size.height * 0.02,
                            //color: Colors.orange,
                            fontFamily: 'Kufi',
                          )),
                    ),
                  ),
                  //Spacer(),
                  widget.scoreExam >= 0
                      ? CircularPercentIndicator(
                          radius: MediaQuery.of(context).size.height * 0.07,
                          lineWidth: 4.0,
                          percent: (widget.scoreExam) / 20,
                          center: Text('${widget.scoreExam}/20',
                              style: TextStyle(
                                  fontFamily: 'Kufi',
                                  fontSize:
                                      MediaQuery.of(context).size.height * 0.04,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white)),
                          progressColor: widget.scoreExam >= 10
                              ? Colors.green[800]
                              : Colors.orange,
                        )
                      : Center(
                          child: Text('  النتيجة : ' + '0/20',
                              textDirection: TextDirection.rtl,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize:
                                    MediaQuery.of(context).size.height * 0.02,
                                //color: Colors.orange,
                                fontFamily: 'Kufi',
                              )),
                        ),
                ],
              ),
              const SizedBox(
                height: 15,
              ),
              Table(
                  // Allows to add a border decoration around your table
                  columnWidths: const {
                    0: FlexColumnWidth(3),
                    1: FlexColumnWidth(3),
                    2: FlexColumnWidth(6),
                    3: FlexColumnWidth(1),
                  },
                  children: [
                    TableRow(
                        decoration: const BoxDecoration(color: Colors.green),
                        children: [
                          Center(
                            child: Text('إجابتك',
                                style: new TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13.0,
                                  //color: Colors.orange,
                                  fontFamily: 'Kufi',
                                )),
                          ),
                          Center(
                            child: Text('الإجابة الصحيحة',
                                style: new TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13.0,
                                  //color: Colors.orange,
                                  fontFamily: 'Kufi',
                                )),
                          ),
                          Center(
                            child: Text('السؤال ',
                                style: new TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13.0,
                                  //color: Colors.orange,
                                  fontFamily: 'Kufi',
                                )),
                          ),
                          Center(
                            child: Text('N°',
                                style: new TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13.0,
                                  //color: Colors.orange,
                                  fontFamily: 'Kufi',
                                )),
                          )
                        ]),
                  ]),
              Column(
                children: List.from(
                  widget._resultWidget.map(
                    (result) => Table(
                        columnWidths: const {
                          0: FlexColumnWidth(3),
                          1: FlexColumnWidth(3),
                          2: FlexColumnWidth(6),
                          3: FlexColumnWidth(1),
                        },
                        border: const TableBorder(
                          //horizontalInside: BorderSide(width: 1, color: Colors.blue, style: BorderStyle.solid),
                          bottom: BorderSide(
                              color: Color.fromARGB(252, 66, 66, 66), width: 1),
                          horizontalInside: BorderSide(
                              color: Color.fromARGB(255, 25, 15, 170),
                              width: 1,
                              style: BorderStyle.solid),
                        ), // Allows to add a border decoration around your table
                        children: [
                          TableRow(children: [
                            result.repU ==
                                    result
                                        .correctRe //  correct anwser color is green and wrong anwser is red
                                ? const Center(
                                    child: Icon(
                                      Icons.check,
                                      size: 31,
                                      color: Colors.green,
                                    ),
                                    /* Text(result.repU,
                                        style: const TextStyle(
                                          fontSize: 13.0,
                                          color: Colors.lightGreen,
                                          //color: Colors.green,
                                          fontFamily: 'Kufi',
                                        )),*/
                                  )
                                : result.repU == ' '
                                    ? const Center(
                                        child: Text(' لم تجب على هذا السؤال ',
                                            textDirection: TextDirection.rtl,
                                            style: TextStyle(
                                                fontSize: 13.0,
                                                color: Colors.orange,
                                                fontFamily: 'Kufi',
                                                fontWeight: FontWeight.bold)),
                                      )
                                    : Center(
                                        child: Text(result.repU,
                                            textDirection: TextDirection.rtl,
                                            style: const TextStyle(
                                                fontSize: 13.0,
                                                color: Colors.red,
                                                fontFamily: 'Kufi',
                                                fontWeight: FontWeight.bold)),
                                      ),
                            Center(
                              child: Text(result.correctRe,
                                  textDirection: TextDirection.rtl,
                                  style: const TextStyle(
                                      fontSize: 13.0,
                                      color: Colors.green,
                                      fontFamily: 'Kufi',
                                      fontWeight: FontWeight.bold)),
                            ),
                            Text(result.textQ,
                                textDirection: TextDirection.rtl,
                                style: const TextStyle(
                                  fontSize: 13.0,
                                  fontWeight: FontWeight.bold,
                                  //color: Colors.orange,
                                  fontFamily: 'Kufi',
                                )),
                            Text((count++).toString(),
                                textDirection: TextDirection.rtl,
                                style: const TextStyle(
                                  fontSize: 13.0,
                                  //color: Colors.orange,
                                  fontFamily: 'Kufi',
                                ))
                          ]),
                        ]),
                  ),
                ),
              )
            ],
          )
        ],
      )),
    );
  }
}
