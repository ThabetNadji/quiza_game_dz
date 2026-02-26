import 'dart:ui';
import 'package:flutter/cupertino.dart';


// Modern timer card with glassmorphism and gradient design
Widget buildTimerCard({
  required int daysRemaining,
  required int hoursRemaining,
  required bool isDark,
}) => buildCompactTimerCard(
  daysRemaining: daysRemaining,
  hoursRemaining: hoursRemaining,
  isDark: isDark,
);

// Compact version with modern design
Widget buildCompactTimerCard({
  required int daysRemaining,
  required int hoursRemaining,
  required bool isDark,
}) {
  return Container(
    margin: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(32),
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          const Color(0xFF1E1E30).withOpacity(0.8),
          const Color(0xFF2A2A40).withOpacity(0.6),
        ],
      ),
      border: Border.all(
        color: CupertinoColors.white.withOpacity(0.1),
        width: 1.5,
      ),
    ),
    child: ClipRRect(
      borderRadius: BorderRadius.circular(32),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            vertical: 32,
            horizontal: 24,
          ),
          child: Column(
            children: [
              // Title with gradient
              ShaderMask(
                shaderCallback: (bounds) => const LinearGradient(
                  colors: [
                    Color(0xFF11998E),
                    Color(0xFF38EF7D),
                    Color(0xFF8EED94),
                  ],
                ).createShader(bounds),
                child: const Text(
                  'العد التنازلي لـشهـادة التعليم المتوسط 2026',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: CupertinoColors.white,
                    fontFamily: 'Kufi',
                    height: 1.5,
                  ),
                ),
              ),
              const SizedBox(height: 32),

              // Countdown boxes
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildModernTimeBox(
                    '00',
                    'دقيقة',
                    const Color(0xFFFFFFFF),
                    const Color(0xFF38EF7D),
                  ),
                 _buildModernTimeBox(
                    hoursRemaining.toString().padLeft(2, '0'),
                    'ساعة',
                    const Color(0xFFFFFFFF),
                    const Color(0xFFFFA500),
                  ),
                  
                  _buildModernTimeBox(
                    daysRemaining.toString(),
                    'يوم',
                    const Color(0xFFFFFFFF),
                    const Color(0xFF38EF7D),
                  ),
                ],
              ),
              const SizedBox(height: 32),

              // Footer message
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      const Color(0xFF11998E).withOpacity(0.3),
                      const Color(0xFF38EF7D).withOpacity(0.3),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: const Color(0xFF38EF7D).withOpacity(0.5),
                    width: 1,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      CupertinoIcons.star_fill,
                      color: Color(0xFF38EF7D),
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'بالتـوفيق لكل مجتهــد',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                        color: Color(0xFF38EF7D),
                        fontFamily: 'Kufi',
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

Widget _buildModernTimeBox(
  String value,
  String label,
  Color startColor,
  Color endColor,
) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(16),
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          startColor.withOpacity(0.2),
          endColor.withOpacity(0.1),
        ],
      ),
      border: Border.all(
        color: endColor.withOpacity(0.3),
        width: 1.5,
      ),
      boxShadow: [
        BoxShadow(
          color: startColor.withOpacity(0.15),
          blurRadius: 12,
          offset: const Offset(0, 4),
        ),
      ],
    ),
    child: Column(
      children: [
        ShaderMask(
          shaderCallback: (bounds) => LinearGradient(
            colors: [startColor, endColor],
          ).createShader(bounds),
          child: Text(
            value,
            style: const TextStyle(
              color: CupertinoColors.white,
              fontFamily: 'Kufi',
              fontSize: 32,
              fontWeight: FontWeight.bold,
              height: 1.0,
              letterSpacing: -1,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            color: endColor.withOpacity(0.8),
            fontFamily: 'Kufi',
            fontSize: 13,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.3,
          ),
        ),
      ],
    ),
  );
}