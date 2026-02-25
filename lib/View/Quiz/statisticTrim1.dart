import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:quiz_game_dz/Services/quizServices.dart';
import 'package:quiz_game_dz/design_system/premium_card.dart';
import 'package:quiz_game_dz/design_system/ios_theme.dart';
// ignore: library_prefixes
import 'userGlobal.dart' as userGlobal;

class StatisticTrim1 extends StatelessWidget {
  final quizServices _quizService = quizServices();
  final Color accentColor = CupertinoColors.systemGreen;

  StatisticTrim1({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = CupertinoTheme.brightnessOf(context) == Brightness.dark;
    
    return FutureBuilder(
      future: _quizService.calculateTrimMastery(
        userGlobal.getUserInfo().getUserID(),
        'first_trim',
      ),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return PremiumCard(
            child: Column(
              children: [
                _buildHeader(isDark),
                const SizedBox(height: 100),
                _buildLoadingCircle(),
                const SizedBox(height: 100),
              ],
            ),
          );
        }

        if (snapshot.hasData) {
          final data = snapshot.data as Map<String, dynamic>;
          final double score = data['score'].toDouble();
          final int maxScore = data['max'];
          final int count = data['count'];
          final double percentage = maxScore > 0 ? (score / maxScore) * 100 : 0;

          return PremiumCard(
            child: Column(
              children: [
                _buildHeader(isDark),
                const SizedBox(height: IOSTheme.spacing4),
                _buildStatsRow(isDark, count, 30), // 30 is total possible exams
                const SizedBox(height: IOSTheme.spacing5),
                _buildProgressCircle(isDark, score, maxScore, percentage),
              ],
            ),
          );
        }

        return _buildEmptyCircle(isDark);
      },
    );
  }

  Widget _buildHeader(bool isDark) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: accentColor.withOpacity(0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              CupertinoIcons.book_fill,
              color: accentColor,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'الفصل الأول',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: isDark ? IOSTheme.darkTextPrimary : IOSTheme.lightTextPrimary,
                fontFamily: 'Kufi',
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsRow(bool isDark, int count, int total) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: accentColor.withOpacity(0.08),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(
              CupertinoIcons.checkmark_circle_fill,
              color: accentColor,
              size: 20,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                'عدد الإختبارات المنجزة',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: isDark ? IOSTheme.darkTextSecondary : IOSTheme.lightTextSecondary,
                  fontFamily: 'Kufi',
                ),
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: accentColor.withOpacity(0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                '$count / $total',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: accentColor,
                  fontFamily: 'SF Pro Display',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressCircle(bool isDark, double score, int maxScore, double percentage) {
    if (score == 0 && maxScore != 0) {
      return _buildEmptyCircle(isDark);
    }

    return Column(
      children: [
        SizedBox(
          width: 160,
          height: 160,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Background circle
              SizedBox(
                width: 160,
                height: 160,
                child: CircularProgressIndicator(
                  value: 1.0,
                  strokeWidth: 12,
                  backgroundColor: Colors.transparent,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    (isDark ? CupertinoColors.white : CupertinoColors.black)
                        .withOpacity(0.1),
                  ),
                ),
              ),
              // Progress circle
              SizedBox(
                width: 160,
                height: 160,
                child: CircularProgressIndicator(
                  value: percentage / 100,
                  strokeWidth: 12,
                  backgroundColor: Colors.transparent,
                  valueColor: AlwaysStoppedAnimation<Color>(accentColor),
                  strokeCap: StrokeCap.round,
                ),
              ),
              // Center text
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '${percentage.toStringAsFixed(1)}%',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: accentColor,
                      fontFamily: 'SF Pro Display',
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'نسبة التقدم',
                    style: TextStyle(
                      fontSize: 13,
                      color: isDark 
                        ? IOSTheme.darkTextSecondary 
                        : IOSTheme.lightTextSecondary,
                      fontFamily: 'Kufi',
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Text(
          '${score.toStringAsFixed(1)} / $maxScore نقطة',
          textDirection: TextDirection.rtl,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: isDark 
              ? IOSTheme.darkTextSecondary 
              : IOSTheme.lightTextSecondary,
            fontFamily: 'Kufi',
          ),
        ),
      ],
    );
  }

  Widget _buildLoadingBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: CupertinoColors.systemGrey.withOpacity(0.2),
        borderRadius: BorderRadius.circular(8),
      ),
      child: const CupertinoActivityIndicator(radius: 8),
    );
  }

  Widget _buildEmptyBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: CupertinoColors.systemGrey.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        '0 / -',
        style: TextStyle(
          fontSize: 14,
          color: CupertinoColors.systemGrey,
          fontFamily: 'Kufi',
        ),
      ),
    );
  }

  Widget _buildLoadingCircle() {
    return const SizedBox(
      height: 160,
      child: Center(
        child: CupertinoActivityIndicator(radius: 16),
      ),
    );
  }

  Widget _buildEmptyCircle(bool isDark) {
    return SizedBox(
      height: 160,
      child: Center(
        child: Text(
          'لم تُجرِ أي إختبار بعد',
          style: TextStyle(
            fontFamily: 'Kufi',
            fontSize: 14,
            color: isDark ? IOSTheme.darkTextSecondary : IOSTheme.lightTextSecondary,
          ),
        ),
      ),
    );
  }
}
