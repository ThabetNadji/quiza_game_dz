import 'package:flutter/material.dart';
import 'package:quiz_game_dz/Services/quizServices.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sleek_circular_slider/sleek_circular_slider.dart';
import 'userGlobal.dart' as userGlobal;

class statisticTrim2 extends StatelessWidget {
  final quizServices _quizService = quizServices();
  String scoreInTrim = "0";
  @override
  Widget build(BuildContext context) {
    return Container(
        margin: const EdgeInsets.only(left: 15.0, right: 15),
        child: Table(children: [
          const TableRow(
              decoration: BoxDecoration(color: Colors.orange),
              children: [
                Center(
                  child: Text(''),
                ),
                Text('الفصل الثاني',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13.0,
                      //color: Colors.orange,
                      fontFamily: 'Kufi',
                    )),
              ]),
          TableRow(children: [
            Center(
              // x , y
              child: FutureBuilder(
                future: _quizService.getExamNumberOfTrim(
                    userGlobal.getUserInfo().getUserID(), 'second_trim'), // x
                builder: (context, snapshot) {
                  if (snapshot.hasData) {
                    // there is some data
                    if (snapshot.data.toString() != '-1') {
                      //return Text(snapshot.data.toString());
                      return FutureBuilder(
                        future: _quizService
                            .getNumberOfExamsInTrim('second_trim'), // y
                        builder: (context, _snapshot) {
                          if (_snapshot.hasData) {
                            if (_snapshot.data.toString() != '-1') {
                              scoreInTrim = _snapshot.data.toString();
                              return Text(
                                ' ${_snapshot.data} / ${snapshot.data}',
                                style: const TextStyle(
                                  fontSize: 13.0,
                                  //color: Colors.orange,
                                  fontFamily: 'Kufi',
                                  color: Colors.white,
                                  //fontWeight: FontWeight.bold
                                ),
                                textDirection: TextDirection.rtl,
                              );
                            } else {
                              // there is a data but an error occured will processing
                              return Text('something went wrong ...');
                            }
                          } else {
                            print('waiting getNumberOfExamsInTrim');
                            return Text(''); // no data to load
                          }
                        },
                      );
                    } else {
                      // there is a data but an error occured will processing
                      return Text('something went wrong ...');
                    }
                  } else {
                    print('waiting getExamNumberOfTrim');
                    return Shimmer.fromColors(
                      baseColor: Colors.black45,
                      highlightColor: Color.fromARGB(255, 190, 190, 190),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: const BoxDecoration(
                            color: Color.fromARGB(31, 73, 73, 73),
                            borderRadius: BorderRadius.all(Radius.circular(5))),
                        //width: 48.0,
                        height: 18.0,
                        //color: Colors.black54,
                      ),
                    );
                  }
                },
              ),
            ),
            Text(
              '  عدد الإختبارات المنجزة  ',
              style: TextStyle(
                //fontWeight: FontWeight.bold,
                fontSize: MediaQuery.of(context).size.height * 0.015, //13
                color: Colors.white,
                fontFamily: 'Kufi',
              ),
              textDirection: TextDirection.rtl,
            ),
          ]),
          TableRow(children: [
            Center(
              child: FutureBuilder(
                future: _quizService.getScoreOfTrim(
                    userGlobal.getUserInfo().getUserID(), 'second_trim'),
                builder: (context, snapshot) {
                  if (snapshot.hasData) {
                    if (snapshot.data.toString() != '-1') {
                      return FutureBuilder(
                        future: _quizService
                            .getNumberOfExamsInTrim('second_trim'), // y
                        builder: (context, _snapshot) {
                          if (_snapshot.hasData) {
                            if (_snapshot.data.toString() != '-1') {
                              scoreInTrim = _snapshot.data.toString();
                              int xy = int.parse(scoreInTrim);
                              double _xy = xy * 20; //note some
                              double userNote =
                                  (snapshot.data / _xy) * 100; // _snapshot.data
                              // String xy_ = _xy.toString();
                              return SizedBox(
                                height:
                                    MediaQuery.of(context).size.height * 0.17,
                                child: SleekCircularSlider(
                                  appearance: CircularSliderAppearance(
                                      customColors: CustomSliderColors(
                                        trackColor: Colors.grey[300],
                                        progressBarColor: Colors.orange,
                                        shadowColor: Colors.orange,
                                      ),
                                      infoProperties: InfoProperties(
                                          mainLabelStyle: TextStyle(
                                        fontSize:
                                            MediaQuery.of(context).size.height *
                                                0.03, //13
                                        color: Colors.orange,
                                        fontFamily: 'Kufi',
                                      )),
                                      animationEnabled: true,
                                      customWidths: CustomSliderWidths(
                                          progressBarWidth: 10)),
                                  min: 0.0,
                                  max: 100,
                                  initialValue: userNote,
                                ),
                              );
                            } else {
                              // there is a data but an error occured will processing
                              return Text('something went wrong ...');
                            }
                          } else {
                            print('waiting getNumberOfExamsInTrim');
                            return SizedBox(
                              height: MediaQuery.of(context).size.height * 0.17,
                              child: const Text(''),
                            );
                          }
                        },
                      );
                    } else {
                      return Text('something went wrong ...');
                    }
                  } else {
                    print('waiting getExamNumberOfTrim');
                    return Shimmer.fromColors(
                      baseColor: Colors.black45,
                      highlightColor: Color.fromARGB(255, 190, 190, 190),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: const BoxDecoration(
                            color: Color.fromARGB(31, 73, 73, 73),
                            borderRadius: BorderRadius.all(Radius.circular(5))),
                        //width: 48.0,
                        height: MediaQuery.of(context).size.height * 0.17, //100
                        //color: Colors.black54,
                      ),
                    );
                  }
                },
              ),
            ),
            Text(
              ' \n \n نسبة التقدم  ',
              style: TextStyle(
                //fontWeight: FontWeight.bold,
                fontSize: MediaQuery.of(context).size.height * 0.015, //13
                //color: Colors.orange,
                fontFamily: 'Kufi',
              ),
              textDirection: TextDirection.rtl,
            ),
          ]),
        ]));
  }
}
