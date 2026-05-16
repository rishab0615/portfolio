import 'dart:ui';

import 'package:flutter/material.dart';

import '../theme/app_decorations.dart';
import '../theme/app_spacing.dart';

class GlassCard extends StatefulWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;
  final bool enableHover;
  final Color? glowColor;

  const GlassCard({
    super.key,
    required this.child,
    this.padding,
    this.onTap,
    this.enableHover = true,
    this.glowColor,
  });

  @override
  State<GlassCard> createState() => _GlassCardState();
}

class _GlassCardState extends State<GlassCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final glow = widget.glowColor;

    Widget content = Transform.translate(
      offset: Offset(0, _hovered ? -4 : 0),
      child: AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
      child: ClipRRect(
        borderRadius: AppSpacing.radiusLg,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            padding: widget.padding ?? const EdgeInsets.all(AppSpacing.lg),
            decoration: AppDecorations.glass().copyWith(
              boxShadow: _hovered && glow != null
                  ? AppDecorations.glow(glow, blur: 16, opacity: 0.2)
                  : [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.2),
                        blurRadius: _hovered ? 28 : 16,
                        offset: const Offset(0, 8),
                      ),
                    ],
            ),
            child: widget.child,
          ),
        ),
      ),
    ),
    );

    if (widget.enableHover) {
      content = MouseRegion(
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: content,
      );
    }

    if (widget.onTap != null) {
      content = GestureDetector(onTap: widget.onTap, child: content);
    }

    return content;
  }
}
