import 'dart:ui';
import 'package:flutter/cupertino.dart';

// Enhanced iOS-style timer card with glassmorphism
Widget buildTimerCard({
  required int daysRemaining,
  required int hoursRemaining,
  required bool isDark,
}) {
  return ClipRRect(
    borderRadius: BorderRadius.circular(24),
    child: BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          // Glass effect with gradient
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              CupertinoColors.white.withOpacity(0.15),
              CupertinoColors.white.withOpacity(0.08),
            ],
          ),
          borderRadius: BorderRadius.circular(24),
          // Glass border with shimmer effect
          border: Border.all(
            color: CupertinoColors.white.withOpacity(0.2),
            width: 1.5,
          ),
          // Subtle shadow for depth
          boxShadow: [
            BoxShadow(
              color: CupertinoColors.black.withOpacity(0.1),
              blurRadius: 30,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          children: [
            // Header row with icon
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'الوقت المتبقي',
                        textAlign: TextAlign.right,
                        style: TextStyle(
                          color: CupertinoColors.white.withOpacity(0.7),
                          fontFamily: 'Kufi',
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          letterSpacing: -0.3,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'شهادة التعليم المتوسط',
                        textAlign: TextAlign.right,
                        style: TextStyle(
                          color: CupertinoColors.white,
                          fontFamily: 'Kufi',
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                          letterSpacing: -0.5,
                          height: 1.2,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                // Icon container with glass effect
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: CupertinoColors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: CupertinoColors.white.withOpacity(0.25),
                      width: 1,
                    ),
                  ),
                  child: const Icon(
                    CupertinoIcons.timer,
                    color: CupertinoColors.white,
                    size: 28,
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 24),
            
            // Glass divider
            Container(
              height: 1,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    CupertinoColors.white.withOpacity(0.0),
                    CupertinoColors.white.withOpacity(0.3),
                    CupertinoColors.white.withOpacity(0.0),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Time blocks row
            Row(
              children: [
                Expanded(
                  child: _buildTimeBlock(
                    value: daysRemaining.toString(),
                    label: 'يـــوم',
                  ),
                ),
                // Glass separator
                Container(
                  width: 1,
                  height: 50,
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        CupertinoColors.white.withOpacity(0.0),
                        CupertinoColors.white.withOpacity(0.3),
                        CupertinoColors.white.withOpacity(0.0),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: _buildTimeBlock(
                    value: hoursRemaining.toString(),
                    label: 'ســـاعة',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}

// Enhanced time block with glass background
Widget _buildTimeBlock({
  required String value,
  required String label,
}) {
  return Container(
    padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
    decoration: BoxDecoration(
      color: CupertinoColors.white.withOpacity(0.08),
      borderRadius: BorderRadius.circular(16),
      border: Border.all(
        color: CupertinoColors.white.withOpacity(0.15),
        width: 1,
      ),
    ),
    child: Column(
      children: [
        Text(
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
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: CupertinoColors.white.withOpacity(0.7),
            fontFamily: 'Kufi',
            fontSize: 14,
            fontWeight: FontWeight.w500,
            letterSpacing: -0.3,
          ),
        ),
      ],
    ),
  );
}

// ALTERNATIVE: More compact version
Widget buildCompactTimerCard({
  required int daysRemaining,
  required int hoursRemaining,
  required bool isDark,
}) {
  return ClipRRect(
    borderRadius: BorderRadius.circular(20),
    child: BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              CupertinoColors.white.withOpacity(0.12),
              CupertinoColors.white.withOpacity(0.06),
            ],
          ),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: CupertinoColors.white.withOpacity(0.18),
            width: 1.5,
          ),
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      ' بداية العد التنازلي لشهادة',
                      style: TextStyle(
                        color: CupertinoColors.white.withOpacity(0.7),
                        fontFamily: 'Kufi',
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      ' التعليم المتوسط BEM',
                      style: TextStyle(
                        color: CupertinoColors.white,
                        fontFamily: 'Kufi',
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        letterSpacing: -0.5,
                      ),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: CupertinoColors.white.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: CupertinoColors.white.withOpacity(0.2),
                      width: 1,
                    ),
                  ),
                  child: const Icon(
                    CupertinoIcons.timer,
                    color: CupertinoColors.white,
                    size: 24,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: _buildCompactTimeBlock(
                    value: daysRemaining.toString(),
                    label: 'يـــوم',
                  ),
                ),
                Container(
                  width: 1,
                  height: 40,
                  margin: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        CupertinoColors.white.withOpacity(0.0),
                        CupertinoColors.white.withOpacity(0.25),
                        CupertinoColors.white.withOpacity(0.0),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: _buildCompactTimeBlock(
                    value: hoursRemaining.toString(),
                    label: 'ســـاعة',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}

Widget _buildCompactTimeBlock({
  required String value,
  required String label,
}) {
  return Column(
    children: [
      Text(
        value,
        style: const TextStyle(
          color: CupertinoColors.white,
          fontFamily: 'Kufi',
          fontSize: 28,
          fontWeight: FontWeight.bold,
          height: 1.0,
          letterSpacing: -0.8,
        ),
      ),
      const SizedBox(height: 2),
      Text(
        label,
        style: TextStyle(
          color: CupertinoColors.white.withOpacity(0.65),
          fontFamily: 'Kufi',
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
      ),
    ],
  );
}

// ALTERNATIVE: With animated gradient border (most premium)
Widget buildPremiumTimerCard({
  required int daysRemaining,
  required int hoursRemaining,
  required bool isDark,
}) {
  return Container(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(24),
      // Animated gradient border effect
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          CupertinoColors.white.withOpacity(0.3),
          CupertinoColors.white.withOpacity(0.1),
          CupertinoColors.white.withOpacity(0.25),
        ],
      ),
      boxShadow: [
        BoxShadow(
          color: CupertinoColors.white.withOpacity(0.1),
          blurRadius: 20,
          offset: const Offset(0, 8),
        ),
      ],
    ),
    child: Padding(
      padding: const EdgeInsets.all(2), // Border width
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  CupertinoColors.white.withOpacity(0.12),
                  CupertinoColors.white.withOpacity(0.08),
                ],
              ),
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 4,
                                height: 16,
                                decoration: BoxDecoration(
                                  color: CupertinoColors.white,
                                  borderRadius: BorderRadius.circular(2),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'الوقت المتبقي',
                                style: TextStyle(
                                  color: CupertinoColors.white.withOpacity(0.8),
                                  fontFamily: 'Kufi',
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: -0.3,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          const Padding(
                            padding: EdgeInsets.only(right: 12),
                            child: Text(
                              'شهادة التعليم المتوسط',
                              style: TextStyle(
                                color: CupertinoColors.white,
                                fontFamily: 'Kufi',
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                                letterSpacing: -0.5,
                                height: 1.2,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            CupertinoColors.white.withOpacity(0.2),
                            CupertinoColors.white.withOpacity(0.1),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: CupertinoColors.white.withOpacity(0.3),
                          width: 1.5,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: CupertinoColors.white.withOpacity(0.15),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: const Icon(
                        CupertinoIcons.timer,
                        color: CupertinoColors.white,
                        size: 26,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: CupertinoColors.white.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: CupertinoColors.white.withOpacity(0.15),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: _buildPremiumTimeBlock(
                          value: daysRemaining.toString(),
                          label: 'يـــوم',
                        ),
                      ),
                      Container(
                        width: 2,
                        height: 45,
                        margin: const EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              CupertinoColors.white.withOpacity(0.0),
                              CupertinoColors.white.withOpacity(0.4),
                              CupertinoColors.white.withOpacity(0.0),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(1),
                        ),
                      ),
                      Expanded(
                        child: _buildPremiumTimeBlock(
                          value: hoursRemaining.toString(),
                          label: 'ســـاعة',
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
    ),
  );
}

Widget _buildPremiumTimeBlock({
  required String value,
  required String label,
}) {
  return Column(
    children: [
      Text(
        value,
        style: const TextStyle(
          color: CupertinoColors.white,
          fontFamily: 'Kufi',
          fontSize: 36,
          fontWeight: FontWeight.bold,
          height: 1.0,
          letterSpacing: -1.2,
          shadows: [
            Shadow(
              color: Color(0x40000000),
              offset: Offset(0, 2),
              blurRadius: 4,
            ),
          ],
        ),
      ),
      const SizedBox(height: 4),
      Text(
        label,
        style: TextStyle(
          color: CupertinoColors.white.withOpacity(0.7),
          fontFamily: 'Kufi',
          fontSize: 14,
          fontWeight: FontWeight.w600,
          letterSpacing: -0.3,
        ),
      ),
    ],
  );
}