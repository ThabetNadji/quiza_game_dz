import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:get/get.dart';
import 'package:quiz_game_dz/Model/users.dart';
import 'package:quiz_game_dz/View/Quiz/signInWelcome.dart';
import 'package:quiz_game_dz/design_system/premium_card.dart';
import 'package:quiz_game_dz/design_system/ios_theme.dart';
import '../ad_helper/coinsController.dart';
import 'GoogleSingInApi.dart';
// ignore: library_prefixes
import 'userGlobal.dart' as userGlobal;

// ignore: must_be_immutable
class MyProfile extends StatefulWidget {
  late users user;
  MyProfile(u) {
    user = u;
  }
  
  @override
  // ignore: library_private_types_in_public_api
  _MyProfileState createState() => _MyProfileState();
}

class _MyProfileState extends State<MyProfile> {
  final coinsController _coinsController = Get.put(coinsController());
  
  @override
  Widget build(BuildContext context) {
    final isDark = CupertinoTheme.brightnessOf(context) == Brightness.dark;
    
    return Container(
      color: isDark ? IOSTheme.darkBackground : IOSTheme.lightBackground,
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(IOSTheme.spacing4),
          physics: const BouncingScrollPhysics(),
          children: [
            const SizedBox(height: 20),
            
            // Header
            Directionality(
              textDirection: TextDirection.rtl,
              child: Text(
                'الملف الشخصي',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: isDark ? IOSTheme.darkTextPrimary : IOSTheme.lightTextPrimary,
                  fontFamily: 'Kufi',
                ),
              ),
            ),
            
            const SizedBox(height: 32),
            
            // Profile Card
            PremiumCard(
              child: Column(
                children: [
                  // Profile Photo
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: CupertinoColors.systemBlue.withOpacity(0.3),
                        width: 3,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: CupertinoColors.systemBlue.withOpacity(0.2),
                          blurRadius: 20,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: ClipOval(
                      child: Image.network(
                        widget.user.getPhotoUrl(),
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: CupertinoColors.systemGrey,
                            child: const Icon(
                              CupertinoIcons.person_fill,
                              size: 50,
                              color: CupertinoColors.white,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: IOSTheme.spacing5),
                  
                  // User Name
                  Directionality(
                    textDirection: TextDirection.rtl,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: CupertinoColors.systemBlue.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            CupertinoIcons.person_fill,
                            color: CupertinoColors.systemBlue,
                            size: 20,
                          ),
                          const SizedBox(width: 10),
                          Flexible(
                            child: Text(
                              widget.user.getUserName(),
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: isDark 
                                  ? IOSTheme.darkTextPrimary 
                                  : IOSTheme.lightTextPrimary,
                                fontFamily: 'Kufi',
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 12),
                  
                  // User ID
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: (isDark ? CupertinoColors.white : CupertinoColors.black)
                          .withOpacity(0.05),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          CupertinoIcons.number,
                          color: isDark 
                            ? IOSTheme.darkTextSecondary 
                            : IOSTheme.lightTextSecondary,
                          size: 16,
                        ),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            'ID: ${widget.user.getUserID()}',
                            style: TextStyle(
                              fontSize: 14,
                              color: isDark 
                                ? IOSTheme.darkTextSecondary 
                                : IOSTheme.lightTextSecondary,
                              fontFamily: 'Kufi',
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 32),
            
            // Logout Button
            Directionality(
              textDirection: TextDirection.rtl,
              child: CupertinoButton(
                padding: EdgeInsets.zero,
                onPressed: () async {
                  await _handleLogout(context);
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFFFF3B30),
                        Color(0xFFFF6B6B),
                      ],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFFF3B30).withOpacity(0.3),
                        blurRadius: 15,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        CupertinoIcons.arrow_right_square_fill,
                        color: CupertinoColors.white,
                        size: 22,
                      ),
                      const SizedBox(width: 10),
                      const Text(
                        'تسجيل الخروج',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: CupertinoColors.white,
                          fontFamily: 'Kufi',
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Future<void> _handleLogout(BuildContext context) async {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => const signInWelcome()),
    );
    
    userGlobal.getUserInfo().setUserID('null');
    _coinsController.initiCoins();
    _coinsController.initCoinsChanger(true);
    
    if (userGlobal.getIsLoginWithGoogle() == true) {
      userGlobal.setIsLoginWithGoogle(false);
      await GoogleSingInApi.logout();
      print('Logged out from Google account');
    } else {
      if (userGlobal.getIsLoginWithFacebook() == true) {
        userGlobal.setIsLoginWithFacebook(false);
        await FacebookAuth.instance.logOut();
        print('Logged out from Facebook account');
      }
    }
  }
}
