import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:quiz_game_dz/View/Quiz/quizTrimester.dart';
import 'package:quiz_game_dz/design_system/premium_card.dart';
import 'package:quiz_game_dz/design_system/ios_theme.dart';

// ignore: camel_case_types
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
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: SizedBox(
        width: cardWidth,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            children: [
              /// 🌫 Glass background
              BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.12),
                        blurRadius: 12,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: _buildContent(context),
                ),
              ),

              /// Asymmetric glass border highlight (top-right & bottom-left)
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

  Widget _buildContent(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withOpacity(0.12),
            borderRadius: BorderRadius.circular(14),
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
    );
  }

  void _navigateToQuiz(BuildContext context) {
    if (trim == "trims" || trim.isEmpty) return;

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

/// Painter for asymmetric diagonal glass border (like CourseContentButton)
class _AsymmetricGlassBorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final radius = 20.0;
    final rrect = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(radius),
    );

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    // Gradient highlights only on top-right & bottom-left
    paint.shader = LinearGradient(
      begin: Alignment.topRight,
      end: Alignment.bottomLeft,
      colors: [
        Colors.white.withOpacity(0.0), // top-left
        Colors.white.withOpacity(0.4), // top-right
        Colors.white.withOpacity(0.0), // bottom-right
        Colors.white.withOpacity(0.4), // bottom-left
      ],
      stops: const [0.0, 0.25, 0.75, 1.0],
    ).createShader(Offset.zero & size);

    canvas.drawRRect(rrect, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
