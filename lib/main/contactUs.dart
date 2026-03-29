import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:quiz_game_dz/design_system/premium_card.dart';
import 'package:quiz_game_dz/design_system/ios_theme.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

// ignore: camel_case_types
class contactUs extends StatelessWidget {
  const contactUs({Key? key}) : super(key: key);

  Future<void> _launchURL(String urlString) async {
    final Uri url = Uri.parse(urlString);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      debugPrint('Could not launch $urlString');
    }
  }

  @override
  Widget build(BuildContext context) {
    final brightness = CupertinoTheme.brightnessOf(context);
    final isDark = brightness == Brightness.dark;

    return CupertinoPageScaffold(
      backgroundColor: isDark ? IOSTheme.scaffoldBackgroundDark : IOSTheme.scaffoldBackgroundLight,
      navigationBar: CupertinoNavigationBar(
        middle: const Text('تواصل معنا', style: TextStyle(fontFamily: 'Kufi')),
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
            _buildSectionHeader('تابعنا', isDark),
            PremiumCard(
              padding: EdgeInsets.zero,
              child: Column(
                children: [
                   _buildListTile(
                    context,
                    title: 'صفحتنا على الفايسبوك',
                    icon: FontAwesomeIcons.facebook,
                    iconColor: const Color(0xFF1877F2),
                    onTap: () => _launchURL('https://www.facebook.com/profile.php?id=100067791386888'),
                    isLast: false,
                    isDark: isDark,
                  ),
                  _buildDivider(isDark),
                  _buildListTile(
                    context,
                    title: 'myeducappse@gmail.com',
                    icon: CupertinoIcons.mail_solid,
                    iconColor: CupertinoColors.systemGreen,
                    onTap: () => _launchURL('mailto:myeducappse@gmail.com'),
                    isLast: true,
                    isDark: isDark,
                  ),
                ],
              ),
            ),

            const SizedBox(height: IOSTheme.spacing6),

            _buildSectionHeader('تطبيقاتنا التعليمية', isDark),
            PremiumCard(
              padding: EdgeInsets.zero,
              child: Column(
                children: [
                  _buildListTile(
                    context,
                    title: 'التعليم الابتدائي',
                    icon: FontAwesomeIcons.shapes, 
                    iconColor: CupertinoColors.systemOrange,
                    onTap: () => _launchURL('https://play.google.com/store/apps/details?id=com.Premaire.ExamensDZ'),
                    isLast: false,
                    isDark: isDark,
                  ),
                  _buildDivider(isDark),
                  _buildListTile(
                    context,
                    title: 'التعليم المتوسط',
                    icon: FontAwesomeIcons.bookOpen,
                    iconColor: CupertinoColors.systemBlue,
                    onTap: () => _launchURL('https://play.google.com/store/apps/details?id=com.Moyenne.ExamensDZ'),
                    isLast: false,
                    isDark: isDark,
                  ),
                  _buildDivider(isDark),
                  _buildListTile(
                    context,
                    title: 'التعليم الثانوي',
                    icon: FontAwesomeIcons.graduationCap,
                    iconColor: CupertinoColors.systemPurple,
                    onTap: () => _launchURL('https://play.google.com/store/apps/details?id=com.Secondaire.ExamensDZ'),
                    isLast: true,
                    isDark: isDark,
                  ),
                ],
              ),
            ),

            const SizedBox(height: IOSTheme.spacing6),

            _buildSectionHeader('معلومات التطبيق', isDark),
             PremiumCard(
              padding: EdgeInsets.zero,
              child: Column(
                children: [
                   _buildListTile(
                    context,
                    title: 'قيم التطبيق',
                    icon: CupertinoIcons.star_fill,
                    iconColor: CupertinoColors.systemYellow,
                    onTap: () => _launchURL('https://play.google.com/store/apps/details?id=com.examens.quiz_game_dz'),
                    isLast: false,
                    isDark: isDark,
                  ),
                  _buildDivider(isDark),
                  _buildListTile(
                    context,
                    title: 'سياسة الخصوصية',
                    icon: CupertinoIcons.lock_shield_fill,
                    iconColor: CupertinoColors.systemGrey,
                    onTap: () => _launchURL('https://examensdz.blogspot.com/2026/03/bem-quiz-dz.html'),
                    isLast: true,
                    isDark: isDark,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),
            Center(
              child: Text(
                'ExamensDZ ${DateTime.now().year} © جميع الحقوق محفوظة',
                style: TextStyle(
                  fontFamily: 'Kufi',
                  color: isDark ? IOSTheme.darkTextSecondary : IOSTheme.lightTextSecondary,
                  fontSize: 12,
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, bool isDark) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, bottom: 8, right: 16),
      child: Text(
        title,
        textAlign: TextAlign.right,
        style: TextStyle(
          fontFamily: 'Kufi',
          fontSize: 13,
          color: isDark ? IOSTheme.darkTextSecondary : IOSTheme.lightTextSecondary,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildDivider(bool isDark) {
    return Divider(
      height: 1,
      thickness: 1,
      indent: 56, 
      color: isDark ? CupertinoColors.systemGrey6.darkColor : CupertinoColors.systemGrey5,
    );
  }

  Widget _buildListTile(
    BuildContext context, {
    required String title,
    required dynamic icon,
    required Color iconColor,
    required VoidCallback onTap,
    required bool isLast,
    required bool isDark,
  }) {
    return CupertinoButton(
      padding: EdgeInsets.zero,
      onPressed: onTap,
      child: Container(
        height: 56,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: const BoxDecoration(
          color: Colors.transparent, 
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end, // RTL Alignment
          children: [
             // Chevron (Left side in RTL visual flow if we want native feel, or allow system RTL)
            Icon(
              CupertinoIcons.chevron_left, 
              size: 20, 
              color: isDark ? CupertinoColors.systemGrey : CupertinoColors.systemGrey3
            ),
             const Spacer(),
            // Text
            Text(
              title,
              textAlign: TextAlign.right, // RTL
              style: TextStyle(
                fontFamily: 'Kufi',
                fontSize: 15, // Slightly smaller for better fit
                color: isDark ? IOSTheme.darkTextPrimary : IOSTheme.lightTextPrimary,
                fontWeight: FontWeight.w500,
              ),
            ),
            
            const SizedBox(width: 16),

            // Icon Box
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: iconColor.withOpacity(0.15),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: icon is IconData 
                  ? Icon(icon, color: iconColor, size: 18)
                  : FaIcon(icon, color: iconColor, size: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
