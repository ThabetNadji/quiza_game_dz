import 'package:flutter/material.dart';
import 'package:quiz_game_dz/View/Quiz/quizMain.dart';
import 'timeRemaing.dart';

class HomePage2 extends StatefulWidget {
  const HomePage2({super.key});

  @override
  State<HomePage2> createState() => _HomePage2State();
}

class _HomePage2State extends State<HomePage2> {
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
            )
          ],
        ),
      ),
    );
  }
}
