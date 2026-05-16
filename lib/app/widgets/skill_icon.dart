import 'package:flutter/material.dart';

import '../theme/app_spacing.dart';

/// Renders a skill icon from assets with consistent sizing and fallback.
class SkillIcon extends StatelessWidget {
  final String? assetPath;
  final IconData fallback;
  final Color color;
  final double size;

  const SkillIcon({
    super.key,
    this.assetPath,
    required this.fallback,
    required this.color,
    this.size = 28,
  });

  @override
  Widget build(BuildContext context) {
    if (assetPath != null) {
      return _assetImage(assetPath!);
    }

    return Icon(fallback, color: color, size: size);
  }

  Widget _assetImage(String path) {
    return Image.asset(
      path,
      width: size,
      height: size,
      fit: BoxFit.contain,
      filterQuality: FilterQuality.medium,
      errorBuilder: (_, __, ___) => Icon(fallback, color: color, size: size - 4),
    );
  }
}

/// Icon container used inside skill cards.
class SkillIconBox extends StatelessWidget {
  final SkillIcon icon;
  final Color accent;

  const SkillIconBox({super.key, required this.icon, required this.accent});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 64,
      height: 64,
      padding: const EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: accent.withValues(alpha: 0.1),
        borderRadius: AppSpacing.radiusMd,
        border: Border.all(color: accent.withValues(alpha: 0.22)),
      ),
      child: Center(child: icon),
    );
  }
}
