import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:scube/utils/constraints.dart';
import 'package:scube/utils/utils.dart';
import 'package:scube/widget/custom_text.dart';

class CircularProgressCard extends StatelessWidget {
  final num value;
  final double maxValue;
  final String unit;
  final int decimalPlaces;

  const CircularProgressCard({
    super.key,
    required this.value,
    required this.maxValue,
    required this.unit,
    this.decimalPlaces = 2,
  });

  @override
  Widget build(BuildContext context) {
    final progress = (value / maxValue).clamp(0.0, 1.0);
    final displayValue =
        value is int ? value.toString() : value.toStringAsFixed(decimalPlaces);
    return Container(
      color: Colors.white,
      child: SizedBox(
        width: 160,
        height: 120,
        child: Stack(
          alignment: Alignment.center,
          children: [
            CustomPaint(
              size: const Size(150, 40),
              painter: _SemiCirclePainter(
                progress: progress,
                progressColor: primaryColor,
                backgroundColor: const Color(0xFFE6F2FF),
              ),
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 24),
                CustomText(
                  text: displayValue,
                  fontSize: 28,
                  fontWeight: FontWeight.w500,
                  color: tTextColor,
                ),
                Utils.verticalSpace(4.0),
                CustomText(text: unit, fontSize: 14, color: tTextColor),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SemiCirclePainter extends CustomPainter {
  final double progress;
  final Color progressColor;
  final Color backgroundColor;

  _SemiCirclePainter({
    required this.progress,
    required this.progressColor,
    required this.backgroundColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final strokeWidth = 14.0;
    final center = Offset(size.width / 2, size.height);
    final radius = size.width / 2;

    final startAngle = math.pi * 0.8; // 180°
    final sweepAngle = math.pi * 1.4; // ~250° like design

    final backgroundPaint =
        Paint()
          ..color = backgroundColor
          ..style = PaintingStyle.stroke
          ..strokeWidth = strokeWidth
          ..strokeCap = StrokeCap.round;

    final progressPaint =
        Paint()
          ..color = progressColor
          ..style = PaintingStyle.stroke
          ..strokeWidth = strokeWidth
          ..strokeCap = StrokeCap.round;

    // Background arc
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle,
      false,
      backgroundPaint,
    );

    // Progress arc
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle * progress,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _SemiCirclePainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
