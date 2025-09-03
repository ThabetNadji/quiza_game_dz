import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:quickalert/models/quickalert_type.dart';
import 'package:quickalert/widgets/quickalert_dialog.dart';
import 'package:quiz_game_dz/Services/quizServices.dart';
import 'package:quiz_game_dz/View/Quiz/roleText.dart';
import 'package:quiz_game_dz/View/Quiz/trimesterWidget.dart';

import '../../main/CurvePainter.dart';
import 'userGlobal.dart' as userGlobal;

// ignore: must_be_immutable, camel_case_types
class quizTrimester extends StatefulWidget {
  late String courseName, trimester;
  quizTrimester(course, trim, {super.key}) {
    courseName = course;
    trimester = trim;
  }
  @override
  // ignore: library_private_types_in_public_api
  _quizTrimesterState createState() => _quizTrimesterState();
}

// ignore: camel_case_types
class _quizTrimesterState extends State<quizTrimester> {
  @override
  void initState() {
    super.initState();
  }

  quizServices quizeServe = quizServices();

  /* 
  void myVoid() {
    print('show quiz rols');
  }

  showAlertDialog(BuildContext context) {
    return const AlertDialog(
      content: Text('hello world'),
    );
  }
  */

  void _showDialog(BuildContext ctx) {
    QuickAlert.show(
      context: context,
      type: QuickAlertType.info,
      barrierDismissible: true,
      confirmBtnText: 'OK',
      confirmBtnColor: Color.fromARGB(255, 6, 108, 9),
      //backgroundColor: Colors.white70,
      backgroundColor: Colors.white60,
      //customAsset: 'assets/images/4.png',

      widget: roleText(),
      //leadingImage: 'assets/custom.gif',
      //text: 'قواعد الإختبار و سلم التنقيط',
      // " عذرا, ليس لديك القيمة الكافية من العملات لإجتياز هذا الإختبار (10 عملات على الأقل)، قم بالضغط على زر 'عملات إضافية' لجمع أكبر قدر من العملات لتتمكن من إجتياز أكبر عدد من الإختبارات ",
    );
  }

  @override
  Widget build(BuildContext context) {
    Widget trimWidget = trimesterWidget(
        'assets/images/no1.png', "1", widget.courseName, widget.trimester);
    Widget trimWidget2 = trimesterWidget(
        'assets/images/no2.png', "2", widget.courseName, widget.trimester);
    Widget trimWidget3 = trimesterWidget(
        'assets/images/no3.png', "3", widget.courseName, widget.trimester);
    var futureExams = quizeServe.getExames(widget.courseName, widget.trimester);

    return Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text("Bem Quiz Dz",
              style: TextStyle(
                  color: Colors.white,
                  fontSize: MediaQuery.of(context).size.height * 0.025)),
        ),
        body: SingleChildScrollView(
          child: Stack(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(
                    height: 20,
                  ),
                  Center(
                    child: Text(
                      'إختبارات ${widget.trimester} في مادة ${widget.courseName}',
                      style: TextStyle(
                          fontSize: MediaQuery.of(context).size.height * 0.02,
                          color: Colors.orange,
                          fontFamily: 'Kufi',
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  CustomPaint(
                    size: const Size(200, 3),
                    painter: CurvePainter(),
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      InkWell(
                          onTap: () {
                            return _showDialog(context);
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            textDirection: TextDirection.rtl,
                            children: [
                              Text(' *إقرأ قواعد الإختبار و سلم التنقيط ',
                                  textDirection: TextDirection.rtl,
                                  style: TextStyle(
                                      height: 1.5,
                                      fontSize:
                                          MediaQuery.of(context).size.height *
                                              0.015,
                                      color: Colors.green,
                                      fontFamily: 'Kufi',
                                      fontWeight: FontWeight.bold)),
                              const Icon(Icons.live_help,
                                  color: Colors.green, size: 17),
                            ],
                          ))
                    ],
                  ),
                  const SizedBox(
                    height: 35,
                  ),
                  // loop for
                  FutureBuilder(
                    future: futureExams,
                    builder: (context, snapshot) {
                      if (snapshot.hasData) {
                        int numberOfExams = snapshot.data;
                        // to assure showing only 3 examns to the max
                        if (numberOfExams > 3) {
                          // ignore: unnecessary_statements
                          numberOfExams == 3;
                        }
                        if (numberOfExams > 0) {
                          return Column(
                            children: <Widget>[
                              for (int i = 0; i < numberOfExams; i++)
                                i == 0
                                    ? trimWidget
                                    : i == 1
                                        ? trimWidget2
                                        : i == 2
                                            ? trimWidget3
                                            : const Text(
                                                ' this text will never shown ... ')
                            ],
                          );
                        } else {
                          return Center(
                            child: Text(
                                ' ... لا يوجد اختبارات في هذا الفصل بعد ،سيتم إضافتها قريبا جدا ',
                                textAlign: TextAlign.center,
                                // ignore: prefer_const_constructors, unnecessary_new
                                style: new TextStyle(
                                    fontSize: 12.0,
                                    color: Colors.white,
                                    fontFamily: 'Kufi',
                                    fontWeight: FontWeight.bold)),
                          );
                        }
                      } else {
                        return const CupertinoActivityIndicator();
                      }
                    },
                  ),
                ],
              )
            ],
          ),
        )); // end column
  }
}
