import 'package:flutter/material.dart';
import 'package:quiz_game_dz/Services/quizServices.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sleek_circular_slider/sleek_circular_slider.dart';
import 'userGlobal.dart' as userGlobal;

class statisticTrim3 extends StatelessWidget {
  final quizServices _quizService = quizServices();
  String scoreInTrim = "0";
  @override
  Widget build(BuildContext context) {
    return Container(
        margin: const EdgeInsets.only(left: 15.0, right: 15),
        child: Table(children: [
          const TableRow(
              decoration: BoxDecoration(color: Colors.purple),
              children: [
                Center(
                  child: Text(''),
                ),
                Text('الفصل الثالث',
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
                    //third_trim
                    userGlobal.getUserInfo().getUserID(),
                    'third_trim'), // x
                builder: (context, snapshot) {
                  if (snapshot.hasData) {
                    // there is some data
                    if (snapshot.data.toString() != '-1') {
                      //return Text(snapshot.data.toString());
                      return FutureBuilder(
                        future: _quizService
                            .getNumberOfExamsInTrim('third_trim'), // y
                        builder: (context, xSnapshot) {
                          if (xSnapshot.hasData) {
                            if (xSnapshot.data.toString() != '-1') {
                              scoreInTrim = xSnapshot.data.toString();
                              return Text(
                                ' ${xSnapshot.data} /  ${snapshot.data}',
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
                              return const Text('something went wrong ...');
                            }
                          } else {
                            //print('waiting getNumberOfExamsInTrim');
                            return const Text(''); // no data to load
                          }
                        },
                      );
                    } else {
                      // there is a data but an error occured will processing
                      return const Text('something went wrong ...');
                    }
                  } else {
                    //print('waiting getExamNumberOfTrim');
                    return Shimmer.fromColors(
                      baseColor: Colors.black45,
                      highlightColor: const Color.fromARGB(255, 190, 190, 190),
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
                    userGlobal.getUserInfo().getUserID(), 'third_trim'),
                builder: (context, snapshot) {
                  if (snapshot.hasData) {
                    if (snapshot.data.toString() != '-1') {
                      return FutureBuilder(
                        future: _quizService
                            .getNumberOfExamsInTrim('third_trim'), // y
                        builder: (context, Mysnapshot) {
                          if (Mysnapshot.hasData) {
                            if (Mysnapshot.data.toString() != '-1') {
                              scoreInTrim = Mysnapshot.data.toString();
                              int xy = int.parse(scoreInTrim);
                              int _xy = xy * 20;
                              //String xy_ = _xy.toString();
                              double userNote = (snapshot.data / _xy) * 100;

                              return SizedBox(
                                height:
                                    MediaQuery.of(context).size.height * 0.17,
                                child: SleekCircularSlider(
                                  appearance: CircularSliderAppearance(
                                      customColors: CustomSliderColors(
                                        trackColor: Colors.grey[300],
                                        progressBarColor: Colors.purple,
                                        shadowColor: Colors.purple,
                                      ),
                                      infoProperties: InfoProperties(
                                          mainLabelStyle: TextStyle(
                                        fontSize:
                                            MediaQuery.of(context).size.height *
                                                0.03, //13
                                        color: Colors.purple,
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
                              return const Text('something went wrong ...');
                            }
                          } else {
                            // print('waiting getNumberOfExamsInTrim');
                            return SizedBox(
                              height: MediaQuery.of(context).size.height * 0.17,
                              child: const Text(''),
                            );
                          }
                        },
                      );
                    } else {
                      return const Text('something went wrong ...');
                    }
                  } else {
                    // print('waiting getExamNumberOfTrim');
                    return Shimmer.fromColors(
                      baseColor: Colors.black45,
                      highlightColor: const Color.fromARGB(255, 190, 190, 190),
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
