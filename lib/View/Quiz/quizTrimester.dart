import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:quiz_game_dz/Services/quizServices.dart';
import 'package:quiz_game_dz/View/Quiz/roleText.dart';
import 'package:quiz_game_dz/View/Quiz/trimesterWidget.dart';
import 'package:quiz_game_dz/design_system/ios_theme.dart';
// ignore: library_prefixes
import 'userGlobal.dart' as userGlobal;

// ignore: must_be_immutable, camel_case_types
class QuizTrimester extends StatefulWidget {
  final String courseName;
  final String trimester;

  QuizTrimester({
    required this.courseName,
    required this.trimester,
    super.key,
  });
  
  @override
  _QuizTrimesterState createState() => _QuizTrimesterState();
}

class _QuizTrimesterState extends State<QuizTrimester> {
  quizServices quizeServe = quizServices();

  void _showDialog(BuildContext ctx) {
    showCupertinoDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: CupertinoAlertDialog(
          title: const Text(
            'قواعد الإختبار',
            style: TextStyle(fontFamily: 'Kufi', fontWeight: FontWeight.bold),
          ),
          content: const Padding(
            padding: EdgeInsets.only(top: 12),
            child: RoleText(),
          ),
          actions: [
            CupertinoDialogAction(
              isDefaultAction: true,
              onPressed: () => Navigator.pop(context),
              child: const Text(
                'حسنا',
                style: TextStyle(fontFamily: 'Kufi', fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = CupertinoTheme.brightnessOf(context) == Brightness.dark;
    
    Widget trimWidget = TrimesterWidget(
        imgpath: 'assets/images/no1.png', 
        examNum: "1", 
        courseName: widget.courseName, 
        trim: widget.trimester
    );
    Widget trimWidget2 = TrimesterWidget(
        imgpath: 'assets/images/no2.png', 
        examNum: "2", 
        courseName: widget.courseName, 
        trim: widget.trimester
    );
    Widget trimWidget3 = TrimesterWidget(
        imgpath: 'assets/images/no3.png', 
        examNum: "3", 
        courseName: widget.courseName, 
        trim: widget.trimester
    );
    var futureExams = quizeServe.getExames(widget.courseName, widget.trimester);

    return CupertinoPageScaffold(
      backgroundColor: isDark ? IOSTheme.scaffoldBackgroundDark : IOSTheme.scaffoldBackgroundLight,
      navigationBar: CupertinoNavigationBar(
        backgroundColor: isDark 
            ? IOSTheme.darkCardBackground.withOpacity(0.8) 
            : CupertinoColors.white.withOpacity(0.8),
        border: null,
        middle: const Text(
          'Bem Quiz Dz',
          style: TextStyle(fontFamily: 'Kufi'),
        ),
      ),
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(IOSTheme.spacing4),
          physics: const BouncingScrollPhysics(),
          children: [
            const SizedBox(height: 20),
            
            // Title
            Directionality(
              textDirection: TextDirection.rtl,
              child: Text(
                'إختبارات ${widget.trimester} في مادة ${widget.courseName}',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  color: CupertinoColors.systemOrange,
                  fontFamily: 'Kufi',
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            
            const SizedBox(height: 20),
            
            // Rules Button
            Directionality(
              textDirection: TextDirection.rtl,
              child: CupertinoButton(
                padding: EdgeInsets.zero,
                onPressed: () => _showDialog(context),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: CupertinoColors.systemGreen.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: CupertinoColors.systemGreen.withOpacity(0.3),
                      width: 1.5,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(
                        CupertinoIcons.info_circle_fill,
                        color: CupertinoColors.systemGreen,
                        size: 20,
                      ),
                      SizedBox(width: 10),
                      Text(
                        'إقرأ قواعد الإختبار و سلم التنقيط',
                        style: TextStyle(
                          fontSize: 15,
                          color: CupertinoColors.systemGreen,
                          fontFamily: 'Kufi',
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            
            const SizedBox(height: 32),
            
            // Exams List
            FutureBuilder(
              future: futureExams,
              builder: (context, snapshot) {
                if (snapshot.hasData) {
                  int numberOfExams = snapshot.data;
                  
                  if (numberOfExams > 3) {
                    numberOfExams = 3;
                  }
                  
                  if (numberOfExams > 0) {
                    return Column(
                      children: <Widget>[
                        for (int i = 0; i < numberOfExams; i++)
                          Padding(
                            padding: const EdgeInsets.only(bottom: IOSTheme.spacing4),
                            child: i == 0
                                ? trimWidget
                                : i == 1
                                    ? trimWidget2
                                    : trimWidget3,
                          ),
                      ],
                    );
                  } else {
                    return Center(
                      child: Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: (isDark ? CupertinoColors.white : CupertinoColors.black)
                              .withOpacity(0.05),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          children: [
                            Icon(
                              CupertinoIcons.doc_text,
                              size: 48,
                              color: isDark 
                                ? IOSTheme.darkTextSecondary 
                                : IOSTheme.lightTextSecondary,
                            ),
                            const SizedBox(height: 16),
                            const Text(
                              'لا يوجد اختبارات في هذا الفصل بعد\nسيتم إضافتها قريبا جدا',
                              textAlign: TextAlign.center,
                              textDirection: TextDirection.rtl,
                              style: TextStyle(
                                fontSize: 16,
                                fontFamily: 'Kufi',
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }
                } else {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.all(40),
                      child: CupertinoActivityIndicator(radius: 16),
                    ),
                  );
                }
              },
            ),
            
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
