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
    
    return PremiumCard(
      child: Column(
        children: [
          // Header
          _buildHeader(isDark),
          
          const SizedBox(height: IOSTheme.spacing4),
          
          // Stats Row
          _buildStatsRow(context, isDark),
          
          const SizedBox(height: IOSTheme.spacing5),
          
          // Progress Circle
          _buildProgressCircle(context, isDark),
        ],
      ),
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

  Widget _buildStatsRow(BuildContext context, bool isDark) {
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
            FutureBuilder(
              future: _quizService.getExamNumberOfTrim(
                userGlobal.getUserInfo().getUserID(),
                'first_trim',
              ),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return _buildLoadingBadge();
                }
                if (snapshot.hasData && snapshot.data.toString() != '-1') {
                  return FutureBuilder(
                    future: _quizService.getNumberOfExamsInTrim('first_trim'),
                    builder: (context, totalSnapshot) {
                      if (totalSnapshot.connectionState == ConnectionState.waiting) {
                        return _buildLoadingBadge();
                      }
                      if (totalSnapshot.hasData && totalSnapshot.data.toString() != '-1') {
                        return Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: accentColor.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            '${snapshot.data} / ${totalSnapshot.data}',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: accentColor,
                              fontFamily: 'Kufi',
                            ),
                          ),
                        );
                      }
                      return _buildEmptyBadge();
                    },
                  );
                }
                return _buildEmptyBadge();
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressCircle(BuildContext context, bool isDark) {
    return FutureBuilder(
      future: _quizService.getScoreOfTrim(
        userGlobal.getUserInfo().getUserID(),
        'first_trim',
      ),
      builder: (context, scoreSnapshot) {
        if (scoreSnapshot.connectionState == ConnectionState.waiting) {
          return _buildLoadingCircle();
        }
        if (scoreSnapshot.hasData && scoreSnapshot.data.toString() != '-1') {
          return FutureBuilder(
            future: _quizService.getNumberOfExamsInTrim('first_trim'),
            builder: (context, totalSnapshot) {
              if (totalSnapshot.connectionState == ConnectionState.waiting) {
                return _buildLoadingCircle();
              }
              if (totalSnapshot.hasData && totalSnapshot.data.toString() != '-1') {
                int totalExams = int.parse(totalSnapshot.data.toString());
                int maxScore = totalExams * 20;
                double percentage = maxScore > 0 ? (scoreSnapshot.data / maxScore) * 100 : 0;
                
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
                                  fontFamily: 'Kufi',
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
                      '${scoreSnapshot.data} / $maxScore نقطة',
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
              return _buildEmptyCircle(isDark);
            },
          );
        }
        return _buildEmptyCircle(isDark);
      },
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
