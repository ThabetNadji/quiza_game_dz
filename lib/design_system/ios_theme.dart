import 'package:flutter/cupertino.dart';

/// iOS 2026 "Modern Minimalist" Design System
/// Focus on clean surfaces, high contrast, and native feel
class IOSTheme {
  IOSTheme._();

  // ==================== COLORS ====================
  
  /// Primary Brand Color - Deep Electric Blue or Vivid Orange
  static const primaryColor = Color(0xFF007AFF); // Classic iOS Blue
  
  // Surfaces
  static const lightBackground = Color(0xFFF2F2F7); // System Grey 6
  static const lightSurface = Color(0xFFFFFFFF);
  static const lightSecondarySurface = Color(0xFFFFFFFF);
  
  static const darkBackground = Color(0xFF000000);
  static const darkSurface = Color(0xFF1C1C1E); // System Grey 6 Dark
  static const darkSecondarySurface = Color.fromARGB(255, 71, 71, 71);

  // Text
  static const lightTextPrimary = Color(0xFF000000);
  static const lightTextSecondary = Color(0xFF8E8E93); // System Grey
  
  static const darkTextPrimary = Color(0xFFFFFFFF);
  static const darkTextSecondary = Color(0xFF8E8E93);

  // ==================== TYPOGRAPHY ====================
  // SF Pro Display - Clean & readable
  
  static const TextStyle largeTitle = TextStyle(
    fontSize: 34,
    fontWeight: FontWeight.bold,
    letterSpacing: 0.37,
    height: 1.2,
    color: lightTextPrimary,
    fontFamily: 'Kufi', // Keeping existing font
  );
  
  static const TextStyle title1 = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    letterSpacing: 0.36,
    height: 1.2,
    fontFamily: 'Kufi',
  );
  
  static const TextStyle title2 = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.35,
    height: 1.3,
    fontFamily: 'Kufi',
  );
  
  static const TextStyle title3 = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.38,
    height: 1.3,
    fontFamily: 'Kufi',
  );
  
  static const TextStyle headline = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.41,
    height: 1.3,
    fontFamily: 'Kufi',
  );
  
  static const TextStyle body = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.41,
    height: 1.4,
    fontFamily: 'Kufi',
  );

  static const TextStyle caption1 = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
    height: 1.3,
    fontFamily: 'Kufi',
  );

  // ==================== SPACING ====================
  static const double spacing2 = 8.0;
  static const double spacing3 = 12.0;
  static const double spacing4 = 16.0;
  static const double spacing5 = 20.0;
  static const double spacing6 = 24.0;
  static const double spacing8 = 32.0;
  
  // ==================== SHAPES ====================
  static const double spacing16 = 64.0;
  
  // ==================== SHAPES ====================
  static const double cardRadius = 16.0;
  static const double buttonRadius = 12.0;

  // Additional surfaces for Dark Mode
  static const darkCardBackground =darkSecondarySurface;

  // ==================== APP SPECIFIC COLORS ====================
  /// Scaffold background color
  static const scaffoldBackgroundLight = lightBackground;
  static const scaffoldBackgroundDark = darkBackground;

  /// Main primary color
  static const mainColor = primaryColor;

  /// Bottom Navigation Bar background color
  static const bottomNavBackgroundLight = lightSurface;
  static const bottomNavBackgroundDark = darkSecondarySurface;

  /// Main surface gradient for the quiz widget
  static const mainSurfaceGradient = RadialGradient(
    center: Alignment.center,
    radius: 1.5,
    colors: [
      Color(0xFF032154),
      mainColor,
      Color(0xFF000428),
    ],
  );

  // ==================== SHADOWS ====================
  // Subtle, diffuse shadows for depth without blur
  static const List<BoxShadow> cardShadow = [
    BoxShadow(
      color: Color(0x0D000000), // 5% Black
      offset: Offset(0, 4),
      blurRadius: 16,
      spreadRadius: 0,
    ),
  ];
}
