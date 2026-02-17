import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:quiz_game_dz/Model/question.dart';
import 'package:quiz_game_dz/Services/courseNameConvertisor.dart';
import 'package:quiz_game_dz/Services/quizServices.dart';
import 'package:quiz_game_dz/View/Buttons/letsGoButton.dart';
import 'package:quiz_game_dz/design_system/ios_theme.dart';
import 'package:quiz_game_dz/design_system/premium_card.dart';
import 'userGlobal.dart' as userGlobal;

class TrimesterWidget extends StatelessWidget {
  final String imgpath;
  final String courseName;
  final String trim;
  final String examNum;

  TrimesterWidget({
    required this.imgpath,
    required this.examNum,
    required this.courseName,
    required this.trim,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    quizServices quizeServe = quizServices();
    //here you can check if a user pass an exam or not
    String season = '2021-2022'; // you have to get season automatically
    courseNameConvertisor convertor = courseNameConvertisor();
    String cCourseName = convertor.convCourseName(courseName);
    String cTrim = convertor.convTrim(trim);
    String examSchema = '$season.$cCourseName.$cTrim.$examNum';
    var examIsPassed = quizeServe.examIsPassed(
        userGlobal.getUserInfo().getUserID(), examSchema);

    return Padding(
      padding: const EdgeInsets.only(bottom: IOSTheme.spacing4),
      child: PremiumCard(
        child: Row(
          children: <Widget>[
            // Icon Area
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: CupertinoColors.systemOrange.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Image.asset(imgpath, height: 40, width: 40),
            ),
            const SizedBox(width: IOSTheme.spacing4),
            
            // Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    'الإختبار رقم $examNum',
                    style: const TextStyle(
                      fontSize: 17.0,
                      color: CupertinoColors.systemOrange,
                      fontFamily: 'Kufi',
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'إختبار تجريبي شامل',
                    style: TextStyle(
                      fontSize: 12,
                      color: CupertinoColors.systemGrey,
                      fontFamily: 'Kufi',
                    ),
                  ),
                ],
              ),
            ),
            
            // Action / Status Area
            ConstrainedBox(
              constraints: const BoxConstraints(minWidth: 80),
              child: FutureBuilder(
                future: examIsPassed,
                builder: (context, snapshot) {
                  if (snapshot.hasData) {
                    if (snapshot.data != -1) {
                      return Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          const Icon(
                            CupertinoIcons.checkmark_circle_fill,
                            color: CupertinoColors.systemGreen,
                            size: 24,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${snapshot.data} / 20',
                            style: const TextStyle(
                              fontSize: 14.0,
                              color: CupertinoColors.systemGreen,
                              fontFamily: 'SF Pro Display',
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      );
                    } else {
                      return LetsGoButton(
                        courseName: courseName,
                        trim: trim,
                        examNum: examNum,
                      );
                    }
                  } else {
                    return const CupertinoActivityIndicator();
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
