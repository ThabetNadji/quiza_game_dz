import 'dart:ui' as ui;
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:quiz_game_dz/design_system/premium_card.dart';
import 'package:quiz_game_dz/design_system/ios_theme.dart';
import '../ad_helper/ad_reward_video_manager.dart';
import '../ad_helper/coinsController.dart';

// ignore: camel_case_types
class coinsBank extends StatefulWidget {
  const coinsBank({Key? key}) : super(key: key);

  @override
  State<coinsBank> createState() => _coinsBankState();
}

class _coinsBankState extends State<coinsBank> with TickerProviderStateMixin {
  final adRewerd_video_Manager = ad_reward_video_manager();
  final coinsController _coinsController = Get.put(coinsController());

  late AnimationController _fadeController;
  late AnimationController _scaleController;
  late AnimationController _slideController;
  late AnimationController _pulseController;

  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    adRewerd_video_Manager.addAds(false, false, true);
    _setupAnimations();
  }

  void _setupAnimations() {
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOut,
    );

    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    _scaleAnimation = CurvedAnimation(
      parent: _scaleController,
      curve: Curves.elasticOut,
    );

    _slideController = AnimationController(
      duration: const Duration(milliseconds: 900),
      vsync: this,
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.2),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutCubic,
    ));

    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat(reverse: true);
    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.05).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    _fadeController.forward();
    _scaleController.forward();
    _slideController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _scaleController.dispose();
    _slideController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = CupertinoTheme.brightnessOf(context) == Brightness.dark;

    return CupertinoPageScaffold(
      backgroundColor: isDark
          ? IOSTheme.scaffoldBackgroundDark
          : IOSTheme.scaffoldBackgroundLight,
      navigationBar: CupertinoNavigationBar(
        middle: const Text('بنك العملات', style: TextStyle(fontFamily: 'Kufi')),
        backgroundColor: isDark
            ? IOSTheme.darkCardBackground.withOpacity(0.8)
            : CupertinoColors.white.withOpacity(0.8),
        border: null,
      ),
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(IOSTheme.spacing4),
          physics: const BouncingScrollPhysics(),
          children: [
            const SizedBox(height: 20),

            // Animated coins image
            FadeTransition(
              opacity: _fadeAnimation,
              child: ScaleTransition(
                scale: _scaleAnimation,
                child: _buildCoinsImage(context, isDark),
              ),
            ),

            const SizedBox(height: 24),

            // Coins balance
            FadeTransition(
              opacity: _fadeAnimation,
              child: _buildCoinsBalance(context, isDark),
            ),

            const SizedBox(height: 32),

            // Info section
            SlideTransition(
              position: _slideAnimation,
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: Column(
                  children: [
                    _buildInfoSection(context, isDark),
                    const SizedBox(height: 40),
                    _buildWatchButton(context, isDark),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildCoinsImage(BuildContext context, bool isDark) {
    return Hero(
      tag: 'coins_bank',
      child: Container(
        height: MediaQuery.of(context).size.height / 4.5,
        width: MediaQuery.of(context).size.width / 2,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: CupertinoColors.systemOrange.withOpacity(0.3),
              blurRadius: 30,
              spreadRadius: 0,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: Image.asset(
            'assets/images/bank05.jpg',
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }

  Widget _buildCoinsBalance(BuildContext context, bool isDark) {
    return Obx(() => _coinsController.coins.value == 0
        ? Container(
            padding: const EdgeInsets.all(20),
            child: const CupertinoActivityIndicator(radius: 16),
          )
        : Center(
            child: Directionality(
              textDirection: TextDirection.rtl,
              child: PremiumCard(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'عملاتك : ${_coinsController.coins.value}',
                      style: TextStyle(
                        fontFamily: 'Kufi',
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: isDark
                            ? IOSTheme.darkTextPrimary
                            : IOSTheme.lightTextPrimary,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: CupertinoColors.systemOrange.withOpacity(0.2),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: CupertinoColors.systemOrange.withOpacity(0.4),
                          width: 2,
                        ),
                      ),
                      child: const FaIcon(
                        FontAwesomeIcons.coins,
                        color: CupertinoColors.systemOrange,
                        size: 24,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ));
  }

  Widget _buildInfoSection(BuildContext context, bool isDark) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        children: [
          // Reward info card
          PremiumCard(
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: CupertinoColors.systemGreen.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const FaIcon(
                    FontAwesomeIcons.gift,
                    color: CupertinoColors.systemGreen,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 16),
                const Expanded(
                  child: Directionality(
                    textDirection: TextDirection.rtl,
                    child: Text(
                      'أحصل على 12 عملة مقابل كل إعلان تشاهده',
                      textAlign:
                          TextAlign.start, // 'start' will be right side in RTL
                      style: const TextStyle(
                        fontFamily: 'Kufi',
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: CupertinoColors.systemGreen,
                        height: 1.5,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: IOSTheme.spacing4),

          // Description card
          PremiumCard(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  CupertinoIcons.info_circle_fill,
                  color: CupertinoColors.systemBlue,
                  size: 24,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    'قم بمشاهدة أكبر عدد من الإعلانات لتحصل على أكبر قدر من العملات لإجتياز كل الإختبارات و ترفع حصيلتك المعرفية',
                    textDirection: TextDirection.rtl, // ← Add this!
                    textAlign:
                        TextAlign.right, // ← Change from 'start' to 'right'
                    style: TextStyle(
                      fontFamily: 'Kufi',
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: isDark
                          ? IOSTheme.darkTextSecondary
                          : IOSTheme.lightTextSecondary,
                      height: 1.6,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWatchButton(BuildContext context, bool isDark) {
    return ScaleTransition(
      scale: _pulseAnimation,
      child: CupertinoButton(
        padding: EdgeInsets.zero,
        onPressed: () {
          adRewerd_video_Manager.showRewardedAd(context);
        },
        child: Container(
          width: MediaQuery.of(context).size.width * 0.7,
          height: 60,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFFFF6B00),
                Color(0xFFFF8C00),
                Color(0xFFFFA500),
              ],
            ),
            boxShadow: [
              BoxShadow(
                color: CupertinoColors.systemOrange.withOpacity(0.4),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: const BoxDecoration(
                  color: CupertinoColors.white,
                  shape: BoxShape.circle,
                ),
                child: const FaIcon(
                  FontAwesomeIcons.youtube,
                  color: Color(0xFFFF0000),
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              const Text(
                'شاهد الآن',
                style: TextStyle(
                  fontFamily: 'Kufi',
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: CupertinoColors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
