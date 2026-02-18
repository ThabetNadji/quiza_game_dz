import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart'; // For specific icon needs if any
import 'package:quickalert/models/quickalert_type.dart';
import 'package:quickalert/widgets/quickalert_dialog.dart';
import 'package:quiz_game_dz/View/Quiz/quizTrimester.dart';
import 'package:quiz_game_dz/design_system/premium_card.dart';
import 'package:quiz_game_dz/design_system/ios_theme.dart';

// ignore: camel_case_types
class QuizButton extends StatelessWidget {
  final String courseName;
  final String trim;
  final IconData icon;
  final Color color;

  const QuizButton(this.courseName, this.icon, this.trim, {super.key, this.color = IOSTheme.primaryColor});

  @override
  Widget build(BuildContext context) {
    // Parent padding is 16*2 = 32. Wrap spacing is 12.
    // Width = (Screen - 32 - 12) / 2
    final double cardWidth = (MediaQuery.of(context).size.width - (IOSTheme.spacing4 * 2) - IOSTheme.spacing3) / 2;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: SizedBox(
        width: cardWidth,
        child: PremiumCard(
        padding: const EdgeInsets.all(12.0),
        onPressed: () {
          if (trim == "trims" || trim.isEmpty) {
             showCupertinoDialog(
              context: context,
              builder: (context) => CupertinoAlertDialog(
                title: const Text('تنبيه', style: TextStyle(fontFamily: 'Kufi')),
                content: const Text('لم تقم بإختيار الفصل الدراسي', style: TextStyle(fontFamily: 'Kufi')),
                actions: [
                  CupertinoDialogAction(
                    isDefaultAction: true,
                    onPressed: () => Navigator.pop(context),
                    child: const Text('حسناً', style: TextStyle(fontFamily: 'Kufi')),
                  ),
                ],
              ),
            );
          } else {
            _navigateToQuiz(context);
          }
        },
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                size: 28,
                color: color,
              ),
            ),
            const SizedBox(width: IOSTheme.spacing4),
            Expanded(
              child: Text(
                courseName,
                textAlign: TextAlign.start,
                style: IOSTheme.headline.copyWith(
                  fontFamily: 'Kufi',
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: CupertinoColors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

  void _navigateToQuiz(BuildContext context) {
    Navigator.push(
      context,
      CupertinoPageRoute(
        builder: (context) => QuizTrimester(
          courseName: courseName,
          trimester: trim,
        ),
      ),
    );
  }
}
