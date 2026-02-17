import 'dart:math';
import 'package:flutter/material.dart';

class MillionaireHexagonPainter extends CustomPainter {
  final Color color;
  final Color borderColor;
  final double borderWidth;
  final bool showGlow;

  MillionaireHexagonPainter({
    required this.color,
    required this.borderColor,
    this.borderWidth = 2.0,
    this.showGlow = false,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final borderPaint = Paint()
      ..color = borderColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = borderWidth;

    if (showGlow) {
      final glowPaint = Paint()
        ..color = borderColor.withOpacity(0.5)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);
      canvas.drawPath(_getHexagonPath(size), glowPaint);
    }

    final path = _getHexagonPath(size);
    canvas.drawPath(path, paint);
    canvas.drawPath(path, borderPaint);
  }

  Path _getHexagonPath(Size size) {
    final path = Path();
    final w = size.width;
    final h = size.height;
    
    // Millionaire style: Long hexagon with points on the left and right
    path.moveTo(20, 0); // Top left start
    path.lineTo(w - 20, 0); // Top right
    path.lineTo(w, h / 2); // Right point
    path.lineTo(w - 20, h); // Bottom right
    path.lineTo(20, h); // Bottom left
    path.lineTo(0, h / 2); // Left point
    path.close();
    
    return path;
  }

  @override
  bool shouldRepaint(covariant MillionaireHexagonPainter oldDelegate) {
    return oldDelegate.color != color || 
           oldDelegate.borderColor != borderColor ||
           oldDelegate.showGlow != showGlow;
  }
}
