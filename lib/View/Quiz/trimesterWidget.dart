// ignore_for_file: no_leading_underscores_for_local_identifiers

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:quiz_game_dz/Model/question.dart';
import 'package:quiz_game_dz/Services/courseNameConvertisor.dart';
import 'package:quiz_game_dz/Services/quizServices.dart';
import 'package:quiz_game_dz/View/Buttons/letsGoButton.dart';
import 'userGlobal.dart' as userGlobal;

class trimesterWidget extends StatelessWidget {
  late String imgpath;
  late String courseName;
  late String trim;
  late String examNum;
  trimesterWidget(String img, String _examNum, String _courseName, String _trim,
      {super.key}) {
    examNum = _examNum;
    imgpath = img;
    courseName = _courseName;
    trim = _trim;
  }
  @override
  Widget build(BuildContext context) {
    quizServices quizeServe = quizServices();
    question _question = question();
    //here you can check if a user pass an exam or not
    String season = '2021-2022'; // you have to get season automatically
    courseNameConvertisor convertor = courseNameConvertisor();
    String cCourseName = convertor.convCourseName(courseName);
    String cTrim = convertor.convTrim(trim);
    String examSchema = '$season.$cCourseName.$cTrim.$examNum';
    var examIsPassed = quizeServe.examIsPassed(
        userGlobal.getUserInfo().getUserID(), examSchema);
    // ignore: unnecessary_new
    return new Column(
      children: [
        Container(
          height: 80.0,
          width: 300,
          margin: const EdgeInsets.all(10.0),
          decoration: BoxDecoration(
            // ignore: prefer_const_constructors
            borderRadius: BorderRadius.all(new Radius.circular(10.0)),
            gradient: const LinearGradient(
                colors: [Color.fromRGBO(251, 192, 45, 1), Colors.redAccent],
                //colors: Colors.accents,
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                tileMode: TileMode.clamp),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.5),
                spreadRadius: 5,
                blurRadius: 7,
                offset: const Offset(0, 3), // changes position of shadow
              ),
            ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              Padding(
                  padding: const EdgeInsets.only(left: 10.0, right: 10.0),
                  child: CircleAvatar(
                    radius: 35.0,
                    child: Image.asset(imgpath),
                  )),
              Expanded(
                  child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                // ignore: prefer_const_literals_to_create_immutables
                children: <Widget>[
                  const Text(''),
                  const Text(
                    'الإختبار رقم ',
                    style: TextStyle(
                        fontSize: 17.0,
                        color: Colors.white70,
                        fontFamily: 'Kufi',
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(
                    height: 8.0,
                  ),
                  const SizedBox(
                    height: 10.0,
                  ),
                ],
              )),
              FutureBuilder(
                future: examIsPassed,
                builder: (ocntext, snapshot) {
                  if (snapshot.hasData) {
                    print('trimWidget ...');
                    print(snapshot.data);
                    if (snapshot.data != -1) {
                      return Column(
                        children: [
                          const Text(''),
                          Container(
                              height: 30,
                              width: 30,
                              child: Image.asset('assets/images/check.png')),
                          Text(' النتيجة : ${snapshot.data}/20',
                              style: const TextStyle(
                                  fontSize: 13.0,
                                  color: Colors.green,
                                  fontFamily: 'Kufi',
                                  fontWeight: FontWeight.bold))
                        ],
                      );
                    } else {
                      letsGoButton _letsGoButton =
                          letsGoButton(courseName, trim, examNum);
                      return _letsGoButton;
                    }
                  } else {
                    return const SizedBox(
                        height: 30,
                        width: 30,
                        child: CupertinoActivityIndicator());
                  }
                },
              ),
              const Text('  '), // to make space
            ],
          ),
        ),
        const SizedBox(
          height: 25,
        )
      ],
    );
  }
}
