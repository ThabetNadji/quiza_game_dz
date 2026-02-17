import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'ios_theme.dart';

/// Premium glassmorphic container with backdrop blur
/// Perfect for iOS 2026 aesthetic with depth and layering
class GlassContainer extends StatelessWidget {
  final Widget? child;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double borderRadius;
  final double blurIntensity;
  final Color? backgroundColor;
  final Color? borderColor;
  final double borderWidth;
  final List<BoxShadow>? shadows;
  final Gradient? gradient;

  const GlassContainer({
    Key? key,
    this.child,
    this.width,
    this.height,
    this.padding,
    this.margin,
    this.borderRadius = IOSTheme.radiusMedium,
    this.blurIntensity = 10.0,
    this.backgroundColor,
    this.borderColor,
    this.borderWidth = IOSTheme.borderThin,
    this.shadows,
    this.gradient,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final brightness = CupertinoTheme.brightnessOf(context);
    final isDark = brightness == Brightness.dark;

    // Default colors based on theme
    final defaultBackground = isDark 
        ? IOSTheme.glassDark 
        : IOSTheme.glassLight;
    
    final defaultBorder = isDark 
        ? IOSTheme.glassBorderDark 
        : IOSTheme.glassBorderLight;

    return Container(
      width: width,
      height: height,
      margin: margin,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: blurIntensity,
            sigmaY: blurIntensity,
          ),
          child: Container(
            padding: padding,
            decoration: BoxDecoration(
              gradient: gradient,
              color: backgroundColor ?? defaultBackground,
              borderRadius: BorderRadius.circular(borderRadius),
              border: Border.all(
                color: borderColor ?? defaultBorder,
                width: borderWidth,
              ),
              boxShadow: shadows ?? IOSTheme.shadowMedium,
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}

/// Glassmorphic button with smooth press animation
class GlassButton extends StatefulWidget {
  final Widget child;
  final VoidCallback? onPressed;
  final double borderRadius;
  final EdgeInsetsGeometry padding;
  final Color? backgroundColor;
  final Gradient? gradient;

  const GlassButton({
    Key? key,
    required this.child,
    this.onPressed,
    this.borderRadius = IOSTheme.radiusMedium,
    this.padding = const EdgeInsets.symmetric(
      horizontal: IOSTheme.spacing6,
      vertical: IOSTheme.spacing4,
    ),
    this.backgroundColor,
    this.gradient,
  }) : super(key: key);

  @override
  State<GlassButton> createState() => _GlassButtonState();
}

class _GlassButtonState extends State<GlassButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: IOSTheme.durationQuick,
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _controller, curve: IOSTheme.standardCurve),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleTapDown(TapDownDetails details) {
    _controller.forward();
  }

  void _handleTapUp(TapUpDetails details) {
    _controller.reverse();
  }

  void _handleTapCancel() {
    _controller.reverse();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: widget.onPressed != null ? _handleTapDown : null,
      onTapUp: widget.onPressed != null ? _handleTapUp : null,
      onTapCancel: widget.onPressed != null ? _handleTapCancel : null,
      onTap: widget.onPressed,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: GlassContainer(
          padding: widget.padding,
          borderRadius: widget.borderRadius,
          backgroundColor: widget.backgroundColor,
          gradient: widget.gradient,
          child: widget.child,
        ),
      ),
    );
  }
}

/// Glass card with optional header and content sections
class GlassCard extends StatelessWidget {
  final Widget? header;
  final Widget content;
  final EdgeInsetsGeometry? padding;
  final double borderRadius;

  const GlassCard({
    Key? key,
    this.header,
    required this.content,
    this.padding,
    this.borderRadius = IOSTheme.radiusLarge,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      borderRadius: borderRadius,
      padding: padding ?? const EdgeInsets.all(IOSTheme.spacing6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (header != null) ...[
            header!,
            const SizedBox(height: IOSTheme.spacing4),
          ],
          content,
        ],
      ),
    );
  }
}
