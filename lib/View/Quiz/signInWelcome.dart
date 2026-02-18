import 'dart:ui' as ui;
import 'package:flutter/cupertino.dart';
import 'package:quiz_game_dz/Model/users.dart';
import 'package:quiz_game_dz/Services/quizServices.dart';
import 'package:quiz_game_dz/design_system/premium_card.dart';
import 'package:quiz_game_dz/design_system/ios_theme.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../ad_helper/interstitialAds.dart';
import 'GoogleSingInApi.dart';
import 'quizIndex.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'NetworkCheck.dart';
import 'userGlobal.dart' as userGlobal;

class signInWelcome extends StatefulWidget {
  const signInWelcome({Key? key}) : super(key: key);
  
  @override
  login_pageWidgetState createState() => login_pageWidgetState();
}

class login_pageWidgetState extends State<signInWelcome> with TickerProviderStateMixin {
  final NetworkCheck networkChecker = NetworkCheck();
  late String emailToCheck;
  final quizServices _quizServices = quizServices();
  bool isLoading = false;
  
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late AnimationController _scaleController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _setupAnimations();
  }

  void _setupAnimations() {
    // Fade animation for logo and text
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOut,
    );

    // Slide animation for buttons
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutCubic,
    ));

    // Scale animation for logo
    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    _scaleAnimation = CurvedAnimation(
      parent: _scaleController,
      curve: Curves.elasticOut,
    );

    // Start animations
    _fadeController.forward();
    _slideController.forward();
    _scaleController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    _scaleController.dispose();
    super.dispose();
  }

  void _showErrorDialog(String message) {
    showCupertinoDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => BackdropFilter(
        filter: ui.ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: CupertinoAlertDialog(
          title: const Text('تنـبـيـه', style: TextStyle(fontFamily: 'Kufi')),
          content: Padding(
            padding: const EdgeInsets.only(top: 8.0),
            child: Text(message, style: const TextStyle(fontFamily: 'Kufi')),
          ),
          actions: [
            CupertinoDialogAction(
              isDefaultAction: true,
              onPressed: () => Navigator.pop(context),
              child: const Text('حسناً', style: TextStyle(fontFamily: 'Kufi', fontWeight: FontWeight.w600)),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final brightness = CupertinoTheme.brightnessOf(context);
    final isDark = brightness == Brightness.dark;

    return CupertinoPageScaffold(
      backgroundColor: isDark ? IOSTheme.scaffoldBackgroundDark : IOSTheme.scaffoldBackgroundLight,
      child: Stack(
        children: [
          // Animated gradient background
          _buildAnimatedBackground(isDark),
          
          // Main content
          SafeArea(
            child: Column(
              children: [
                const Spacer(flex: 2),

                // Animated logo with glass effect
                FadeTransition(
                  opacity: _fadeAnimation,
                  child: ScaleTransition(
                    scale: _scaleAnimation,
                    child: _buildGlassLogo(isDark),
                  ),
                ),
                
                const SizedBox(height: IOSTheme.spacing6),
                
                // Animated welcome text
                FadeTransition(
                  opacity: _fadeAnimation,
                  child: Column(
                    children: [
                      Text(
                        'مرحباً بك',
                        style: IOSTheme.largeTitle.copyWith(
                          color: isDark ? IOSTheme.darkTextPrimary : IOSTheme.lightTextPrimary,
                          fontFamily: 'Kufi',
                          fontSize: 34,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: IOSTheme.spacing2),
                      Text(
                        'سجل الدخول للمتابعة',
                        style: IOSTheme.body.copyWith(
                          color: isDark ? IOSTheme.darkTextSecondary : IOSTheme.lightTextSecondary,
                          fontFamily: 'Kufi',
                          fontSize: 17,
                        ),
                      ),
                    ],
                  ),
                ),

                const Spacer(flex: 3),

                // Animated buttons
                SlideTransition(
                  position: _slideAnimation,
                  child: FadeTransition(
                    opacity: _fadeAnimation,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: IOSTheme.spacing6),
                      child: Column(
                        children: [
                          FutureBuilder(
                            future: networkChecker.isInternet(),
                            builder: (context, snapshot) {
                              if (snapshot.connectionState == ConnectionState.waiting) {
                                return _buildLoadingState(isDark);
                              }
                              if (snapshot.hasData && snapshot.data.toString() == 'true') {
                                return Column(
                                  children: [
                                    _buildGoogleButton(isDark),
                                    const SizedBox(height: IOSTheme.spacing3),
                                    _buildFacebookButton(isDark),
                                  ],
                                );
                              } else {
                                return _buildNoConnectionState(isDark);
                              }
                            }
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                
                const Spacer(flex: 1),
                
                // Privacy footer
                FadeTransition(
                  opacity: _fadeAnimation,
                  child: _buildPrivacyFooter(isDark),
                ),
                
                const SizedBox(height: IOSTheme.spacing4),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnimatedBackground(bool isDark) {
    return Positioned.fill(
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isDark
              ? [
                  const Color(0xFF000000),
                  const Color(0xFF1C1C1E),
                  const Color(0xFF2C2C2E),
                ]
              : [
                  const Color(0xFFFFFFFF),
                  const Color(0xFFF2F2F7),
                  const Color(0xFFE5E5EA),
                ],
          ),
        ),
        child: Stack(
          children: [
            // Floating orbs for depth
            Positioned(
              top: -100,
              right: -100,
              child: Container(
                width: 300,
                height: 300,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      (isDark ? CupertinoColors.systemBlue : CupertinoColors.systemBlue.darkColor)
                          .withOpacity(0.15),
                      const Color(0x00000000), // Transparent
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: -150,
              left: -150,
              child: Container(
                width: 400,
                height: 400,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      (isDark ? CupertinoColors.systemPurple : CupertinoColors.systemPurple.darkColor)
                          .withOpacity(0.1),
                      const Color(0x00000000), // Transparent
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGlassLogo(bool isDark) {
    return Hero(
      tag: 'app_logo',
      child: Container(
        width: 160,
        height: 160,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isDark
              ? [
                  CupertinoColors.systemBlue.darkColor.withOpacity(0.2),
                  CupertinoColors.systemPurple.darkColor.withOpacity(0.2),
                ]
              : [
                  CupertinoColors.systemBlue.withOpacity(0.1),
                  CupertinoColors.systemPurple.withOpacity(0.1),
                ],
          ),
          boxShadow: [
            BoxShadow(
              color: (isDark ? CupertinoColors.systemBlue.darkColor : CupertinoColors.systemBlue)
                  .withOpacity(0.3),
              blurRadius: 40,
              spreadRadius: 0,
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(80),
          child: BackdropFilter(
            filter: ui.ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: (isDark ? CupertinoColors.white : CupertinoColors.black).withOpacity(0.05),
                border: Border.all(
                  color: (isDark ? CupertinoColors.white : CupertinoColors.black).withOpacity(0.1),
                  width: 1.5,
                ),
              ),
              padding: const EdgeInsets.all(30),
              child: Image.asset(
                'assets/images/CustomSplashLogo.png',
                fit: BoxFit.contain,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGoogleButton(bool isDark) {
    return Container(
      width: double.infinity,
      height: 56,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF4285F4).withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: CupertinoButton(
        padding: EdgeInsets.zero,
        color: const Color(0xFF4285F4),
        borderRadius: BorderRadius.circular(16),
        onPressed: isLoading ? null : _handleGoogleSignIn,
        child: isLoading 
          ? const CupertinoActivityIndicator(color: CupertinoColors.white)
          : Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 24,
                  height: 24,
                  decoration: const BoxDecoration(
                    color: CupertinoColors.white,
                    shape: BoxShape.circle,
                  ),
                  padding: const EdgeInsets.all(3),
                  child: Image.asset(
                    'assets/images/google.png',
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(width: 12),
                const Text(
                  'المتابعة باستخدام Google',
                  style: TextStyle(
                    fontFamily: 'Kufi', 
                    fontWeight: FontWeight.w600,
                    fontSize: 17,
                    color: CupertinoColors.white,
                    letterSpacing: -0.3,
                  ),
                ),
              ],
            ),
      ),
    );
  }

  Widget _buildFacebookButton(bool isDark) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ui.ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          width: double.infinity,
          height: 56,
          decoration: BoxDecoration(
            color: isDark 
              ? CupertinoColors.white.withOpacity(0.1)
              : CupertinoColors.black.withOpacity(0.05),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isDark 
                ? CupertinoColors.white.withOpacity(0.15)
                : CupertinoColors.black.withOpacity(0.1),
              width: 1,
            ),
          ),
          child: CupertinoButton(
            padding: EdgeInsets.zero,
            borderRadius: BorderRadius.circular(16),
            onPressed: () => _showErrorDialog('خاصية تسجيل الدخول باستخدام فيسبوك غير متوفرة حالياً'),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/images/facebook.jpeg',
                  height: 24,
                  width: 24,
                ),
                const SizedBox(width: 12),
                Text(
                  'المتابعة باستخدام Facebook',
                  style: TextStyle(
                    fontFamily: 'Kufi',
                    fontWeight: FontWeight.w600,
                    fontSize: 17,
                    color: isDark ? CupertinoColors.white : CupertinoColors.black,
                    letterSpacing: -0.3,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLoadingState(bool isDark) {
    return Container(
      padding: const EdgeInsets.all(32),
      child: Column(
        children: [
          CupertinoActivityIndicator(
            radius: 16,
            color: isDark ? CupertinoColors.white : CupertinoColors.black,
          ),
          const SizedBox(height: 16),
          Text(
            'جارٍ التحميل...',
            style: TextStyle(
              fontFamily: 'Kufi',
              fontSize: 15,
              color: isDark ? IOSTheme.darkTextSecondary : IOSTheme.lightTextSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNoConnectionState(bool isDark) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ui.ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: (isDark ? CupertinoColors.systemRed.darkColor : CupertinoColors.systemRed)
                .withOpacity(0.1),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: (isDark ? CupertinoColors.systemRed.darkColor : CupertinoColors.systemRed)
                  .withOpacity(0.3),
              width: 1,
            ),
          ),
          child: Row(
            children: [
              Icon(
                CupertinoIcons.wifi_slash,
                color: isDark ? CupertinoColors.systemRed.darkColor : CupertinoColors.systemRed,
                size: 28,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  'لا يوجد اتصال بالإنترنت',
                  style: TextStyle(
                    fontFamily: 'Kufi',
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                    color: isDark ? CupertinoColors.systemRed.darkColor : CupertinoColors.systemRed,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPrivacyFooter(bool isDark) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Text(
        'بتسجيل الدخول، أنت توافق على شروط الخدمة وسياسة الخصوصية',
        textAlign: TextAlign.center,
        style: TextStyle(
          fontFamily: 'Kufi',
          fontSize: 13,
          color: (isDark ? IOSTheme.darkTextSecondary : IOSTheme.lightTextSecondary)
              .withOpacity(0.7),
          height: 1.4,
        ),
      ),
    );
  }

  // Business logic methods remain unchanged
  Future<void> _handleGoogleSignIn() async {
    setState(() { isLoading = true; });
    try {
      await googleSingIn(context);
    } catch (e) {
      if (mounted) _showErrorDialog('فشل تسجيل الدخول: $e');
    } finally {
      if (mounted) setState(() { isLoading = false; });
    }
  }

  Future<void> googleSingIn(context) async {
    try {
      final googleUser = await GoogleSingInApi.login();
      if (googleUser == null) return;

      emailToCheck = googleUser.email;
      Future futureResult = _quizServices.userIsExist(emailToCheck);
      await userChecked(
        futureResult,
        googleUser.displayName,
        googleUser.photoUrl,
        context,
        'googleLogin',
      );
    } catch (e) {
      throw 'فشل في تسجيل الدخول بواسطة Google';
    }
  }

  Future<void> userChecked(Future<dynamic> futureResult, String? name,
      String? photoUrl, context, String? param) async {
    final prefs = await SharedPreferences.getInstance();
    
    try {
      final result = await futureResult;
      
      if (result == null) throw 'فشل في استرداد بيانات المستخدم';

      users us0 = users();
      us0.setUserID(emailToCheck);
      us0.setUserName(name ?? 'مستخدم');
      us0.setPhotoUrl(photoUrl ?? '');
      us0.setScore(result.getScore() ?? 0);

      userGlobal.setIsLoginWithGoogle(true);
      userGlobal.setUserInfo(us0);
      
      if (param == 'googleLogin') {
        prefs.setString('emailToCheck', emailToCheck);
        prefs.setString('name', name ?? 'مستخدم');
        prefs.setInt('score', result.getScore() ?? 0);
        prefs.setString('photoUrl', photoUrl.toString());
      }

      if (result.getUserID() == 'nullID' || result.getUserID() == null) {
        _quizServices.addNewUser(us0.getUserID(), us0.getUserName());
      }
      
      if (mounted) {
        Navigator.of(context).pushReplacement(
          CupertinoPageRoute(builder: (context) => quizIndex(us0)),
        );
      }
    } catch (e) {
       if (mounted) _showErrorDialog('حدث خطأ أثناء معالجة بيانات المستخدم: $e');
    }
  }
}