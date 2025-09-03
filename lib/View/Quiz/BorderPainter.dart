import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class BorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final path = Path();
    // Choose the starting point here
    path.moveTo(size.width * 0.90, 0);

    // Define the vertices in the desired order
    path.lineTo(size.width, size.height * sqrt(3) / 4);
    path.lineTo(size.width * 0.90, size.height * sqrt(3) / 2);
    path.lineTo(size.width * 0.10, size.height * sqrt(3) / 2);
    path.lineTo(0, size.height * sqrt(3) / 4);
    path.lineTo(size.width * 0.10, 0);
    path.lineTo(size.width * 0.90, 0);
    // Close the path to connect the last point to the starting point
    path.close();

    final paint = Paint()
      ..color = Colors.white // Border color
      ..style = PaintingStyle.stroke // Stroke
      ..strokeWidth = 2.0; // Border width

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return false;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
