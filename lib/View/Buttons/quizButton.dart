import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:quiz_game_dz/View/Quiz/quizTrimester.dart';
import 'package:quiz_game_dz/design_system/premium_card.dart';
import 'package:quiz_game_dz/design_system/ios_theme.dart';

class QuizButton extends StatelessWidget {
  final String courseName;
  final String trim;
  final IconData icon;
  final Color color;

  const QuizButton(
    this.courseName,
    this.icon,
    this.trim, {
    super.key,
    this.color = IOSTheme.primaryColor,
  });

  @override
  Widget build(BuildContext context) {
    final double cardWidth =
        (MediaQuery.of(context).size.width -
                (IOSTheme.spacing4 * 2) -
                IOSTheme.spacing3) /
            2;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2), // less vertical space
      child: SizedBox(
        width: cardWidth,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(18), // slightly smaller radius
          child: Stack(
            children: [
              // 🌫 Glass blur background
              BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10), // less blur
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      vertical: 8, horizontal: 10), // smaller padding
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: PremiumCard(
                    padding: const EdgeInsets.all(8.0),
                    backgroundColor: Colors.transparent,
                    onPressed: () {
                      // Original navigation logic
                      if (trim == "trims" || trim.isEmpty) {
                        showCupertinoDialog(
                          context: context,
                          builder: (context) => CupertinoAlertDialog(
                            title: const Text(
                              'تنبيه',
                              style: TextStyle(fontFamily: 'Kufi', fontSize: 14),
                            ),
                            content: const Text(
                              'لم تقم بإختيار الفصل الدراسي',
                              style: TextStyle(fontFamily: 'Kufi', fontSize: 13),
                            ),
                            actions: [
                              CupertinoDialogAction(
                                isDefaultAction: true,
                                onPressed: () => Navigator.pop(context),
                                child: const Text(
                                  'حسناً',
                                  style: TextStyle(fontFamily: 'Kufi', fontSize: 14),
                                ),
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
                          padding: const EdgeInsets.all(8), // smaller icon container
                          decoration: BoxDecoration(
                            color: color.withOpacity(0.12),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            icon,
                            size: 24, // smaller icon
                            color: color,
                          ),
                        ),
                        const SizedBox(width: IOSTheme.spacing3), // smaller spacing
                        Expanded(
                          child: Text(
                            courseName,
                            textAlign: TextAlign.start,
                            style: IOSTheme.headline.copyWith(
                              fontFamily: 'Kufi',
                              fontSize: 13, // smaller font
                              fontWeight: FontWeight.w600,
                              color: CupertinoColors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // Asymmetric corner highlight
              Positioned.fill(
                child: IgnorePointer(
                  child: CustomPaint(
                    painter: _AsymmetricGlassBorderPainter(),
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

/// Painter for asymmetric diagonal glass border (top-right & bottom-left)
class _AsymmetricGlassBorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final radius = 18.0;
    final rrect = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(radius),
    );

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5; // slightly thinner border

    paint.shader = LinearGradient(
      begin: Alignment.topRight,
      end: Alignment.bottomLeft,
      colors: [
        Colors.white.withOpacity(0.0), // top-left
        Colors.white.withOpacity(0.35), // top-right
        Colors.white.withOpacity(0.0), // bottom-right
        Colors.white.withOpacity(0.35), // bottom-left
      ],
      stops: const [0.0, 0.25, 0.75, 1.0],
    ).createShader(Offset.zero & size);

    canvas.drawRRect(rrect, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
