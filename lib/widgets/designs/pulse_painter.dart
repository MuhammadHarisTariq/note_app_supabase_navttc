import 'dart:math' as math;

import 'package:flutter/material.dart';

class PulsePainter extends CustomPainter {
  final double progress;
  PulsePainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    // pulse-line animation: 0->50%->100% timing
    double left, width, opacity;
    if (progress < 0.5) {
      final t = progress / 0.5;
      left = size.width * 0.3 * t;
      width = size.width * 0.4 * t;
      opacity = 0.6 * t;
    } else {
      final t = (progress - 0.5) / 0.5;
      left = size.width * (0.3 + 0.7 * t);
      width = size.width * 0.4 * (1 - t);
      opacity = 0.6 * (1 - t);
    }

    final paint = Paint()
      ..color = const Color(0xFFF5A623).withValues(alpha: opacity)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4);

    canvas.drawRect(
      Rect.fromLTWH(left, 0, math.max(0, width), size.height),
      paint,
    );
  }

  @override
  bool shouldRepaint(PulsePainter old) => old.progress != progress;
}