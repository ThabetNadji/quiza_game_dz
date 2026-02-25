import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'dart:ui';
import 'package:get/get.dart';
import 'package:quiz_game_dz/Model/question.dart';
import 'package:quiz_game_dz/Model/userDetails.dart';
import 'package:quiz_game_dz/Services/quizServices.dart';
import 'package:quiz_game_dz/View/Quiz/quizWidget.dart';
import 'package:quiz_game_dz/design_system/ios_theme.dart';
import '../Quiz/userGlobal.dart' as userGlobal;
import '../ad_helper/coinsController.dart';

class LetsGoButton extends StatelessWidget {
  final String courseName;
  final String trim;
  final String examNum;
  final int attemptNum;

  LetsGoButton({
    required this.courseName,
    required this.trim,
    required this.examNum,
    required this.attemptNum,
    super.key,
  });

  final quizServices _quizService = quizServices();
  final coinsController _coinsController = Get.put(coinsController());

  void showAlertDialog(BuildContext context) {
    showCupertinoDialog(
      context: context,
      builder: (BuildContext context) {
        return BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            color: Colors.black.withOpacity(0.3),
            child: CupertinoAlertDialog(
              title: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min, // optional, keeps them tight
                children: [
                  Icon(
                    CupertinoIcons.exclamationmark_triangle_fill,
                    color: CupertinoColors.systemOrange,
                    size: 24,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'تحذير',
                    style: TextStyle(
                      fontFamily: 'Kufi',
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: CupertinoColors.systemOrange,
                    ),
                  ),
                ],
              ),
              content: const Padding(
                padding: const EdgeInsets.only(top: 16),
                child: Text(
                  "عذرا, ليس لديك القيمة الكافية من العملات لإجتياز هذا الإختبار (10 عملات على الأقل)، قم بالتوجه الى ' بنك العملات ' لجمع أكبر قدر من العملات لتتمكن من إجتياز أكبر عدد من الإختبارات",
                  style: TextStyle(
                    fontFamily: 'Kufi',
                    fontSize: 16,
                    color: CupertinoColors.white,
                    height: 1.4,
                  ),
                  textAlign: TextAlign.right,
                  textDirection: TextDirection.rtl,
                ),
              ),
              actions: [
                CupertinoDialogAction(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text(
                    'موافق',
                    style: TextStyle(
                      fontFamily: 'Kufi',
                      fontWeight: FontWeight.w600,
                      color: CupertinoColors.activeGreen,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _quizService.getUserCoins(
        userGlobal.getUserInfo().userID.toString(),
      ),
      builder: ((context, snapshot) {
        if (snapshot.hasData) {
          return GestureDetector(
            onTap: () {
              userGlobal.setExamName(courseName);
              userGlobal.setTrimester(trim);
              userGlobal.setExamNum(examNum);
              userGlobal.setAttemptNum(attemptNum);

              // Robust parsing of coin balance
              int coins_ = 0;
              var data = snapshot.data;
              if (data is int) {
                coins_ = data;
              } else if (data is Map && data.containsKey('coins')) {
                coins_ = int.parse(data['coins'].toString());
              } else if (data is String) {
                coins_ = int.tryParse(data) ?? 0;
              }

              if (coins_ >= 10) {
                Navigator.pushReplacement(
                  context,
                  CupertinoPageRoute(
                    builder: (context) => FutureBuilder(
                      future: _quizService.getListQuestion(
                          examNum, courseName, trim),
                      builder: (context, snapshot) {
                        if (snapshot.hasData) {
                          final List<Map<String, dynamic>> listMap =
                              snapshot.data;
                          final List<question> listQuestion = [];

                          for (var map in listMap) {
                            final q = question();
                            q.set_Question(
                                map['rep1'],
                                map['rep2'],
                                map['rep3'],
                                map['rep4'],
                                map['questionText'],
                                map['correctRepNum']);
                            listQuestion.add(q);
                          }

                          final userX = userDetails(
                              userGlobal.getUserInfo().getUserName(),
                              userGlobal.getUserInfo().getUserID());

                          return QuizWidget(
                            listQuiz: listQuestion,
                            userDet: userX,
                            firstQuestion: true,
                          );
                        } else {
                          return _buildLoadingScreen(examNum);
                        }
                      },
                    ),
                  ),
                );
              } else {
                showAlertDialog(context);
              }
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 11),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF43E97B), Color(0xFF1B7A3E)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF43E97B).withOpacity(0.35),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Text(
                'إبدأ الإختبار',
                style: TextStyle(
                  fontFamily: 'Kufi',
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: Colors.white,
                ),
              ),
            ),
          );
        } else {
          return const CupertinoActivityIndicator();
        }
      }),
    );
  }

  Widget _buildLoadingScreen(String examNum) {
    return Scaffold(
      backgroundColor: const Color(0xFF010842),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CupertinoActivityIndicator(
                radius: 20, color: CupertinoColors.white),
            const SizedBox(height: 24),
            Text(
              'جاري تحضير الإختبار رقم $examNum',
              style: const TextStyle(
                fontFamily: 'Kufi',
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              '... يرجى الإنتظار لحظة',
              style: TextStyle(
                fontFamily: 'Kufi',
                fontSize: 12,
                color: Colors.white70,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
