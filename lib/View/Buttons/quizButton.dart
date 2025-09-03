// ignore_for_file: no_leading_underscores_for_local_identifiers

import 'package:flutter/material.dart';
import 'package:quickalert/models/quickalert_type.dart';
import 'package:quickalert/widgets/quickalert_dialog.dart';
import 'package:quiz_game_dz/View/Quiz/quizTrimester.dart';

import '../../main/CurvePainter.dart';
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
            //showAlertDialog(context);
            QuickAlert.show(
                customAsset: 'assets/images/error_message.png',
                context: context,
                type: QuickAlertType.error,
                //textColor: Colors.red,
                titleColor: Colors.red,
                text: 'لم تقم بإختيار الفصل الدراسي',
                //textColor: Colors.red,

                confirmBtnText: 'OK',
                backgroundColor: Colors.white60,
                confirmBtnColor: Color.fromARGB(255, 242, 19, 3));
          } else {
            doGetTrim(context);
          }
        },
      ),
    );
  }

  // ignore: non_constant_identifier_names
  void doGetTrim(context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => quizTrimester(courseName, trim)),
    );
  }
}
