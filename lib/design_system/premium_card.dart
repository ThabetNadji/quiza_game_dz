import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart'; // Needed for shadows/elevation if Cupertino doesn't suffice
import 'ios_theme.dart';

/// A premium, solid card with subtle shadow.
/// Replaces the glassmorphic container for a cleaner look.
class PremiumCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final VoidCallback? onPressed;
  final Color? backgroundColor;

  const PremiumCard({
    Key? key,
    required this.child,
    this.padding,
    this.margin,
    this.onPressed,
    this.backgroundColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final brightness = CupertinoTheme.brightnessOf(context);
    final isDark = brightness == Brightness.dark;

    final color = backgroundColor ?? 
        (isDark ? IOSTheme.darkSurface : IOSTheme.lightSurface);

    final card = Container(
      padding: padding ?? const EdgeInsets.all(IOSTheme.spacing4),
      margin: margin ?? const EdgeInsets.symmetric(vertical: IOSTheme.spacing2),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(IOSTheme.cardRadius),
        boxShadow: isDark ? [] : IOSTheme.cardShadow, // Shadows only in light mode usually
      ),
      child: child,
    );

    if (onPressed != null) {
      return CupertinoButton(
        padding: EdgeInsets.zero,
        onPressed: onPressed,
        pressedOpacity: 0.7, // Classic iOS press effect
        child: card,
      );
    }

    return card;
  }
}

/// A "Hero" card for the top of screens (e.g. Countdown)
/// Typically has a subtle gradient or bold color background.
class HeroCard extends StatelessWidget {
  final Widget child;
  final Gradient? gradient;

  const HeroCard({
    Key? key,
    required this.child,
    this.gradient,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(IOSTheme.spacing6),
      decoration: BoxDecoration(
        gradient: gradient ?? const LinearGradient(
          colors: [Color(0xFF007AFF), Color(0xFF00C7BE)], // Blue to Teal
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(IOSTheme.cardRadius),
        boxShadow: [
          BoxShadow(
            color: (gradient?.colors.first ?? const Color(0xFF007AFF)).withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: child,
    );
  }
}
