import 'dart:ui';

import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_spacing.dart';

abstract final class AppDecorations {
  static List<BoxShadow> glow(Color color, {double blur = 24, double opacity = 0.35}) {
    return [
      BoxShadow(
        color: color.withValues(alpha: opacity),
        blurRadius: blur,
        spreadRadius: 0,
      ),
      BoxShadow(
        color: color.withValues(alpha: opacity * 0.5),
        blurRadius: blur * 2,
        spreadRadius: 2,
      ),
    ];
  }

  static BoxDecoration glass({
    Color? tint,
    double opacity = 0.08,
    double borderOpacity = 0.15,
    BorderRadius? borderRadius,
  }) {
    return BoxDecoration(
      color: (tint ?? AppColors.surface).withValues(alpha: opacity + 0.04),
      borderRadius: borderRadius ?? AppSpacing.radiusLg,
      border: Border.all(
        color: AppColors.onSurface.withValues(alpha: borderOpacity),
        width: 1,
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.25),
          blurRadius: 24,
          offset: const Offset(0, 8),
        ),
      ],
    );
  }

  static Widget glassPanel({
    required Widget child,
    EdgeInsetsGeometry? padding,
    BorderRadius? borderRadius,
    double blur = 12,
  }) {
    return ClipRRect(
      borderRadius: borderRadius ?? AppSpacing.radiusLg,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
        child: Container(
          padding: padding ?? const EdgeInsets.all(AppSpacing.lg),
          decoration: glass(borderRadius: borderRadius),
          child: child,
        ),
      ),
    );
  }

  static LinearGradient primaryGradient = const LinearGradient(
    colors: [AppColors.primary, AppColors.secondary, AppColors.tertiary],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static LinearGradient heroGlow = LinearGradient(
    colors: [
      AppColors.primary.withValues(alpha: 0.4),
      AppColors.secondary.withValues(alpha: 0.25),
      AppColors.tertiary.withValues(alpha: 0.1),
      Colors.transparent,
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
