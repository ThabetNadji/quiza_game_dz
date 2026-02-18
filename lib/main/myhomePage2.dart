import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'dart:ui';
import 'package:quiz_game_dz/View/Quiz/quizIndex.dart';
import 'package:quiz_game_dz/View/Quiz/quizMain.dart';
import 'package:quiz_game_dz/View/Quiz/signInWelcome.dart';
import 'package:quiz_game_dz/View/Quiz/userGlobal.dart' as userGlobal;
import 'package:quiz_game_dz/design_system/premium_card.dart';
import 'package:quiz_game_dz/design_system/ios_theme.dart';
import 'package:url_launcher/url_launcher.dart';
import 'timerCard.dart';

class HomePage2 extends StatefulWidget {
  const HomePage2({super.key});

  @override
  State<HomePage2> createState() => _HomePage2State();
}

class _HomePage2State extends State<HomePage2> {
  final String now = DateTime.now().year.toString();

  Future<void> _launchURL(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final brightness = CupertinoTheme.brightnessOf(context);
    final isDark = brightness == Brightness.dark;

    

    return Directionality(
      textDirection: TextDirection.rtl,
      child: CupertinoPageScaffold(
        backgroundColor: isDark
            ? IOSTheme.scaffoldBackgroundDark
            : IOSTheme.scaffoldBackgroundLight,
        navigationBar: CupertinoNavigationBar(
          middle: const Text('Bem Quiz Game Dz',
              style: TextStyle(fontFamily: 'Kufi')),
          backgroundColor: isDark
              ? IOSTheme.darkCardBackground.withOpacity(0.8)
              : CupertinoColors.white.withOpacity(0.8),
          border: null,
        ),
        child: SafeArea(
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(
                parent: BouncingScrollPhysics()),
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: IOSTheme.spacing4),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: IOSTheme.spacing2),
                      _buildCountdownContent(isDark),
                      const SizedBox(height: IOSTheme.spacing6),
                      PremiumCard(
                        backgroundColor: isDark
                            ? Color(0xFF000000)
                            : CupertinoColors.white.withOpacity(0.8),
                        onPressed: () {
                          if (userGlobal.isLoginWithGoogle == true) {
                            Navigator.push(
                              context,
                              CupertinoPageRoute(
                                builder: (context) =>
                                    quizIndex(userGlobal.getUserInfo()),
                              ),
                            );
                          } else {
                            Navigator.push(
                              context,
                              CupertinoPageRoute(
                                builder: (context) => signInWelcome(),
                              ),
                            );
                          }
                        },
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(25),
                          child: Stack(
                            children: [
                              // 🌫 Glass blur background
                              BackdropFilter(
                                filter:
                                    ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: IOSTheme.spacing4,
                                      horizontal: IOSTheme.spacing4),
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
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'إبدء المراجعة',
                                              style: IOSTheme.title2.copyWith(
                                                color: isDark
                                                    ? IOSTheme.darkTextPrimary
                                                    : IOSTheme.lightTextPrimary,
                                                fontFamily: 'Kufi',
                                              ),
                                            ),
                                            const SizedBox(
                                                height: IOSTheme.spacing2),
                                            Text(
                                              'أسئلة تفاعلية لجميع المواد',
                                              style: IOSTheme.body.copyWith(
                                                color: isDark
                                                    ? IOSTheme.darkTextSecondary
                                                    : IOSTheme
                                                        .lightTextSecondary,
                                                fontFamily: 'Kufi',
                                                fontSize: 15,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Container(
                                        padding: const EdgeInsets.all(
                                            IOSTheme.spacing3),
                                        decoration: const BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: CupertinoColors.activeGreen,
                                        ),
                                        child: const Icon(
                                          CupertinoIcons.play_fill,
                                          color: CupertinoColors.white,
                                          size: 28,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),

                              // ✨ Asymmetric corner glass border highlight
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
                      const SizedBox(height: IOSTheme.spacing8),
                      /* Text(
                        'روابط سريعة',
                        style: IOSTheme.headline.copyWith(
                          color: isDark
                              ? IOSTheme.darkTextSecondary
                              : IOSTheme.lightTextSecondary,
                          fontFamily: 'Kufi',
                        ),
                      ),
                      const SizedBox(height: IOSTheme.spacing2),
                      ClipRRect(
                        borderRadius:
                            BorderRadius.circular(IOSTheme.cardRadius),
                        child: Container(
                          color: isDark
                              ? IOSTheme.darkSurface
                              : IOSTheme.lightSurface,
                          child: Column(
                            children: [
                              _buildListTile(
                                icon: CupertinoIcons.star_fill,
                                iconColor: CupertinoColors.systemOrange,
                                title: 'قيم التطبيق',
                                isDark: isDark,
                                onTap: () => _launchURL(
                                    'https://play.google.com/store/apps/details?id=com.examens.quiz_game_dz'),
                              ),
                              _buildDivider(isDark),
                              _buildListTile(
                                icon: CupertinoIcons.app_badge_fill,
                                iconColor: CupertinoColors.systemBlue,
                                title: 'تطبيقات أخرى',
                                isDark: isDark,
                                onTap: () => _launchURL(
                                    'https://play.google.com/store/apps/dev?id=5349427085100767597&pli=1'),
                                isLast: true,
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: IOSTheme.spacing16), */
                      Center(
                        child: Text(
                          'جميع الحقوق محفوظة © $now ExamensDZ',
                          style: IOSTheme.caption1.copyWith(
                            color: IOSTheme.lightTextSecondary,
                            fontFamily: 'Kufi',
                          ),
                        ),
                      ),
                      const SizedBox(height: IOSTheme.spacing8),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCountdownContent(bool isDark) {
    final DateTime examDate = DateTime(2026, 06, 06);
    final Duration remaining = examDate.difference(DateTime.now());
    final int daysRemaining = remaining.inDays.clamp(0, 999);
    final int hoursRemaining = remaining.inHours % 24;

    return buildCompactTimerCard(
      daysRemaining: daysRemaining,
      hoursRemaining: hoursRemaining,
      isDark: isDark,
    ); 
  }

  Widget _buildTimeBlock(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: CupertinoColors.white,
            fontSize: 36,
            fontWeight: FontWeight.w700,
            fontFamily: 'SF Pro Display',
          ),
        ),
        Text(
          label,
          style: TextStyle(
            color: CupertinoColors.white.withOpacity(0.9),
            fontSize: 13,
            fontFamily: 'Kufi',
          ),
        ),
      ],
    );
  }

  Widget _buildListTile({
    required IconData icon,
    required Color iconColor,
    required String title,
    required bool isDark,
    required VoidCallback onTap,
    bool isLast = false,
  }) {
    return CupertinoButton(
      onPressed: onTap,
      padding: EdgeInsets.zero,
      pressedOpacity: 0.7,
      child: Container(
        padding: const EdgeInsets.symmetric(
            horizontal: IOSTheme.spacing4, vertical: 12),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: iconColor.withOpacity(0.15),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: iconColor, size: 22),
            ),
            const SizedBox(width: IOSTheme.spacing4),
            Expanded(
              child: Text(
                title,
                style: IOSTheme.body.copyWith(
                  color: isDark
                      ? IOSTheme.darkTextPrimary
                      : IOSTheme.lightTextPrimary,
                  fontFamily: 'Kufi',
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const Icon(
              CupertinoIcons.chevron_right, // Changed from chevron_left for RTL
              size: 20,
              color: CupertinoColors.systemGrey3,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDivider(bool isDark) {
    return Divider(
      height: 1,
      thickness: 0.5,
      indent: 56,
      color: isDark ? CupertinoColors.systemGrey4 : CupertinoColors.systemGrey5,
    );
  }
}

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

