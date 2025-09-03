import 'package:flutter/material.dart';
import 'package:quiz_game_dz/View/Quiz/quizMain.dart';
import 'package:url_launcher/url_launcher.dart';
import 'CurvePainter.dart';
import 'timeRemaing.dart';

class HomePage2 extends StatefulWidget {
  const HomePage2({super.key});

  @override
  State<HomePage2> createState() => _HomePage2State();
}

class _HomePage2State extends State<HomePage2> {
  String now = DateTime.now().year.toString();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(
              height: 10, //Use of SizedBox
            ),
            timeRemaining(),
            const SizedBox(
              height: 10, //Use of SizedBox
            ),
            Center(
              child: Column(
                children: <Widget>[
                  const SizedBox(
                    height: 15, //Use of SizedBox
                  ),
                  Column(
                    children: <Widget>[
                      const SizedBox(
                        height: 2,
                      ),
                      Column(
                        children: <Widget>[
                          quizMain(
                              'assets/images/quiz.png',
                              ' حضر لشهادة التعليم المتوسط بطريقة مسلية  و  ممتعة  مع   Bem Quiz Dz  ',
                              'إبدء'),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(
              height: MediaQuery.of(context).size.height / 14, //Use of SizedBox
            ),
            SizedBox(
              width: MediaQuery.of(context).size.width / 1.25,
              height: 5, //Use of SizedBox
              child: CustomPaint(
                size: const Size(200, 3),
                painter: CurvePainter(),
              ),
            ),
            SizedBox(
              height: MediaQuery.of(context).size.height / 14, //Use of SizedBox
            ),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Column(
                children: [
                  InkWell(
                      child: Text('قيمنا على منتجر التطبيقات',
                          style: TextStyle(
                              fontFamily: 'Kufi',
                              fontSize: MediaQuery.of(context).size.width / 35,
                              fontWeight: FontWeight.bold)),
                      onTap: () => launch(
                          'https://play.google.com/store/apps/details?id=com.examens.quiz_game_dz')),
                  Image(
                    image: const AssetImage('assets/images/rating.png'),
                    height: MediaQuery.of(context).size.height / 7,
                    width: MediaQuery.of(context).size.width / 2,
                  ),
                ],
              ),
              Column(
                children: [
                  InkWell(
                      child: Text('إكتشف المزيد من تطبيقاتنا',
                          style: TextStyle(
                              fontFamily: 'Kufi',
                              fontSize: MediaQuery.of(context).size.width / 35,
                              fontWeight: FontWeight.bold)),
                      onTap: () => launch(
                          'https://play.google.com/store/apps/dev?id=5349427085100767597&pli=1')),
                  Image(
                    image:
                        const AssetImage('assets/images/google-play-badge.png'),
                    height: MediaQuery.of(context).size.height / 7,
                    width: MediaQuery.of(context).size.width / 2.5,
                  ),
                ],
              )
            ]),
            SizedBox(
              width: MediaQuery.of(context).size.width / 1.25,
              height: 5, //Use of SizedBox
              child: CustomPaint(
                size: const Size(200, 3),
                painter: CurvePainter(),
              ),
            ),
            Center(
                child: Text('$now  ExamensDZ  جميع الحقوق محفوظة    ',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontFamily: 'Kufi',
                        fontSize: MediaQuery.of(context).size.height * 0.012,
                        fontWeight: FontWeight.bold)))
          ],
        ),
      ),
    );
  }
}
