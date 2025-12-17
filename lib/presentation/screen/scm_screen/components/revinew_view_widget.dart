import 'package:flutter/material.dart';
import 'package:scube/presentation/screen/scm_screen/components/circularProgressCard.dart';

class RevenueCircularProgressCard extends StatelessWidget {
  final num value;
  final double maxValue;
  final String unit;

  const RevenueCircularProgressCard({
    super.key,
    required this.value,
    required this.maxValue,
    required this.unit,
  });

  @override
  Widget build(BuildContext context) {
    return CircularProgressCard(value: value, maxValue: maxValue, unit: unit);
  }
}
