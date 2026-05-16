import 'package:flutter/material.dart';

/// Consistent spacing scale for the portfolio.
abstract final class AppSpacing {
  static const double xxs = 4;
  static const double xs = 8;
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
  static const double xxl = 48;
  static const double section = 64;
  static const double sectionLg = 80;

  static const EdgeInsets sectionPadding = EdgeInsets.symmetric(
    vertical: sectionLg,
    horizontal: lg,
  );

  static BorderRadius radiusSm = BorderRadius.circular(8);
  static BorderRadius radiusMd = BorderRadius.circular(12);
  static BorderRadius radiusLg = BorderRadius.circular(16);
  static BorderRadius radiusXl = BorderRadius.circular(20);
  static BorderRadius radiusPill = BorderRadius.circular(999);
}
