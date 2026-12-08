import 'package:flutter/material.dart';

abstract final class BottomNavGeometry {
  static const double labelSize = 10.0;

  static double barHeight(BuildContext context) {
    final labelHeight = MediaQuery.textScalerOf(context).scale(labelSize);
    return 36.0 + 2 * labelHeight * 1.45;
  }

  static double contentBottomClearance(BuildContext context) {
    return MediaQuery.paddingOf(context).bottom + 16.0;
  }
}
