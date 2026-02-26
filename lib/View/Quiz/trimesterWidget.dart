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
    String season = userGlobal.getSeason();
    courseNameConvertisor convertor = courseNameConvertisor();
    String cCourseName = convertor.convCourseName(courseName);
    String cTrim = convertor.convTrim(trim);
    String examSchema1 = '$season.$cCourseName.$cTrim.$examNum.attempt1';
    String examSchema2 = '$season.$cCourseName.$cTrim.$examNum.attempt2';
    
    var attempt1Score = quizeServe.examIsPassed(
        userGlobal.getUserInfo().getUserID(), examSchema1);
    var attempt2Score = quizeServe.examIsPassed(
        userGlobal.getUserInfo().getUserID(), examSchema2);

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
              constraints: const BoxConstraints(minWidth: 100),
              child: FutureBuilder(
                future: Future.wait([attempt1Score, attempt2Score]),
                builder: (context, AsyncSnapshot<List<dynamic>> snapshot) {
                  if (snapshot.hasData) {
                    final score1 = snapshot.data![0];
                    final score2 = snapshot.data![1];

                    List<Widget> children = [];

                    // Show Attempt 1 score if it exists
                    if (score1 != -1) {
                      children.add(_buildScoreChip(score1, 1));
                    }

                    // Show Attempt 2 score if it exists
                    if (score2 != -1) {
                      children.add(const SizedBox(height: 6));
                      children.add(_buildScoreChip(score2, 2));
                    }

                    // Show Button if attempts remaining
                    if (score1 == -1) {
                      // No attempt yet
                      return LetsGoButton(
                        courseName: courseName,
                        trim: trim,
                        examNum: examNum,
                        attemptNum: 1,
                      );
                    } else if (score2 == -1) {
                      // Only 1 attempt done
                      return Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          LetsGoButton(
                            courseName: courseName,
                            trim: trim,
                            examNum: examNum,
                            attemptNum: 2,
                          ),
                          const SizedBox(height: 8),
                          _buildScoreChip(score1, 1),
                        ],
                      );
                    } else {
                      // Both attempts done
                      return Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          _buildScoreChip(score1, 1),
                          const SizedBox(height: 6),
                          _buildScoreChip(score2, 2),
                        ],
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

  Widget _buildScoreChip(dynamic score, int attempt) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'محاولة: $attempt ',
              style: const TextStyle(
                fontSize: 11,
                color: CupertinoColors.systemGrey,
                fontFamily: 'Kufi',
              ),
            ),
            
          ],
        ),
        Row(mainAxisSize: MainAxisSize.min,
        children:[const Icon(
              CupertinoIcons.checkmark_circle_fill,
              color: CupertinoColors.systemGreen,
              size: 16,
            ),
        Text(
          '$score / 20',
          style: const TextStyle(
            fontSize: 14.0,
            color: CupertinoColors.systemGreen,
            fontFamily: 'SF Pro Display',
            fontWeight: FontWeight.bold,
          ),
        ),])
      ],
    );
  }
}
