import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class HexagonPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final path = Path();
    path.lineTo(size.width * 0.90, 0);
    path.lineTo(size.width, size.height * sqrt(3) / 4);
    path.lineTo(size.width * 0.90, size.height * sqrt(3) / 2);
    path.lineTo(size.width * 0.10, size.height * sqrt(3) / 2);
    path.lineTo(0, size.height * sqrt(3) / 4);
    path.lineTo(size.width * 0.10, 0);
    path.close();

    const gradient = LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        Color.fromARGB(255, 3, 33, 84),
        Color.fromARGB(255, 1, 8, 66),
        Color.fromARGB(255, 3, 33, 84),
      ], // Define your gradient colors here
    );

    final Paint paint;
    paint = Paint()
      ..shader = (gradient.createShader(
          Rect.fromCircle(center: const Offset(10, 20), radius: 29)));

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return false;
  }
}
