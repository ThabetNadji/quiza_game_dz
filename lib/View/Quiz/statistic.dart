import 'package:flutter/cupertino.dart';
import 'package:quiz_game_dz/View/Quiz/statisticTrim1.dart';
import 'package:quiz_game_dz/View/Quiz/statisticTrim2.dart';
import 'package:quiz_game_dz/View/Quiz/statisticTrim3.dart';
import 'package:quiz_game_dz/design_system/ios_theme.dart';

class Statistic extends StatefulWidget {
  const Statistic({Key? key}) : super(key: key);

  @override
  // ignore: library_private_types_in_public_api
  _StatisticState createState() => _StatisticState();
}

class _StatisticState extends State<Statistic> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOut,
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = CupertinoTheme.brightnessOf(context) == Brightness.dark;
    
    return Container(
      color: isDark ? IOSTheme.darkBackground : IOSTheme.lightBackground,
      child: SafeArea(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: ListView(
            padding: const EdgeInsets.all(IOSTheme.spacing4),
            physics: const BouncingScrollPhysics(),
            children: [
              const SizedBox(height: 8),
              
              // Header
              _buildHeader(isDark),
              
              const SizedBox(height: 24),
              
              // Trim 1
              StatisticTrim1(),
              
              const SizedBox(height: IOSTheme.spacing4),
              
              // Trim 2
              StatisticTrim2(),
              
              const SizedBox(height: IOSTheme.spacing4),
              
              // Trim 3
              StatisticTrim3(),
              
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(bool isDark) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: CupertinoColors.systemBlue.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Image.asset(
              'assets/images/statistic.png',
              width: 28,
              height: 28,
            ),
          ),
          const SizedBox(width: 12),
          Text(
            'إحصائيات',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 22,
              color: isDark ? IOSTheme.darkTextPrimary : IOSTheme.lightTextPrimary,
              fontFamily: 'Kufi',
            ),
          ),
        ],
      ),
    );
  }
}
