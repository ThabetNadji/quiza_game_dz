import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:quiz_game_dz/View/Quiz/statisticTrim1.dart';
import 'package:quiz_game_dz/View/Quiz/statisticTrim2.dart';
import 'package:quiz_game_dz/View/Quiz/statisticTrim3.dart';
//import 'package:quiz_game_dz/main.dart';

// ignore: camel_case_types
class statistic extends StatefulWidget {
  @override
  _statisticState createState() => _statisticState();
}

// ignore: camel_case_types
class _statisticState extends State<statistic> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Stack(
        children: [
          Column(
            children: [
              const SizedBox(
                height: 5,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                      width: 40,
                      height: 40,
                      decoration: const BoxDecoration(
                          image: DecorationImage(
                              //fit: BoxFit.fill,
                              image:
                                  AssetImage('assets/images/statistic.png')))),
                  const Text('        '),
                  const Text('إحصائيات',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 17.0,
                        //color: Colors.orange,
                        fontFamily: 'Kufi',
                      ))
                ],
              ),
              const SizedBox(
                height: 20,
              ),
              statisticTrim1(),
              const SizedBox(
                height: 0,
              ),
              statisticTrim2(),
              const SizedBox(
                height: 0,
              ),
              statisticTrim3(),
            ],
          )
        ],
      ),
    );
  }
}
