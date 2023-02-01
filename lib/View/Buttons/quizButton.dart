// ignore_for_file: no_leading_underscores_for_local_identifiers

import 'package:flutter/material.dart';
import 'package:quiz_game_dz/View/Quiz/quizTrimester.dart';
//import '../ad_helper/interstitialAds.dart';

// ignore: camel_case_types
class quizButton extends StatelessWidget {
  late String courseName, trim;
  late IconData icon;
  //final interstitlaAds _interstitlaAds = interstitlaAds();
  quizButton(course, _icon, _trim, {super.key}) {
    courseName = course;
    icon = _icon;
    trim = _trim;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(8),
      width: MediaQuery.of(context).size.width * 0.37, //130,
      height: MediaQuery.of(context).size.height * 0.45, //45,
      child: ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          //primary: Color.fromARGB(255, 22, 133, 66),
          primary: const Color.fromARGB(220, 1, 83, 15),
          onPrimary: const Color.fromARGB(255, 5, 88, 15),
        ),
        label: Text(
          courseName,
          style: TextStyle(
              color: Colors.white,
              fontFamily: 'Kufi',
              fontSize: MediaQuery.of(context).size.height * 0.012,
              fontWeight: FontWeight.bold),
        ),
        icon: Icon(
          icon,
          color: Colors.white,
        ),
        onPressed: () {
          if (trim == "trims") {
            // لم تقم بإختيار الفصل الدراسي
            showAlertDialog(context);
          } else {
            /* try {
              _interstitlaAds.interstitialAd?.show();
              // ignore: empty_catches
            } catch (e) {
              print(' interstitial ads faid to load ... ');
              print(e);
            }*/
            doGetTrim(context);
          }
        },
      ),
    );
  }

  void showAlertDialog(context) {
    showDialog(
        context: context,
        builder: (context) => AlertDialog(
              content: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  RichText(
                    text: const TextSpan(
                      children: [
                        WidgetSpan(
                          child: Icon(
                            Icons.warning,
                            size: 31,
                            color: Colors.red,
                          ),
                        ),
                        TextSpan(
                            text: "  لم تقم بإختيار الفصل الدراسي  ",
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 11,
                                fontFamily: 'Kufi',
                                fontWeight: FontWeight.bold)),
                      ],
                    ),
                  )
                ],
              ),
            ));
  }

  // ignore: non_constant_identifier_names
  void doGetTrim(context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => quizTrimester(courseName, trim)),
    );
  }
}
