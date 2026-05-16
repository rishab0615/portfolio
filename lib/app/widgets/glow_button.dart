import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/app_colors.dart';
import '../theme/app_decorations.dart';
import '../theme/app_spacing.dart';

enum GlowButtonVariant { filled, outlined, ghost }

class GlowButton extends StatefulWidget {
  final String label;
  final IconData? icon;
  final VoidCallback? onPressed;
  final GlowButtonVariant variant;
  final bool compact;

  const GlowButton({
    super.key,
    required this.label,
    this.icon,
    this.onPressed,
    this.variant = GlowButtonVariant.filled,
    this.compact = false,
  });

  @override
  State<GlowButton> createState() => _GlowButtonState();
}

class _GlowButtonState extends State<GlowButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final enabled = widget.onPressed != null;
    final padding = widget.compact
        ? const EdgeInsets.symmetric(horizontal: 16, vertical: 10)
        : const EdgeInsets.symmetric(horizontal: 24, vertical: 14);

    final isFilled = widget.variant == GlowButtonVariant.filled;
    final isOutlined = widget.variant == GlowButtonVariant.outlined;

    return MouseRegion(
      onEnter: enabled ? (_) => setState(() => _hovered = true) : null,
      onExit: enabled ? (_) => setState(() => _hovered = false) : null,
      child: AnimatedOpacity(
        opacity: enabled ? 1 : 0.45,
        duration: const Duration(milliseconds: 200),
        child: AnimatedScale(
          scale: enabled && _hovered ? 1.03 : 1.0,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          child: GestureDetector(
            onTap: widget.onPressed,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              padding: padding,
              decoration: BoxDecoration(
                gradient: isFilled && enabled
                    ? AppDecorations.primaryGradient
                    : null,
                color: widget.variant == GlowButtonVariant.ghost
                    ? (_hovered && enabled
                        ? AppColors.primary.withValues(alpha: 0.12)
                        : Colors.transparent)
                    : null,
                borderRadius: AppSpacing.radiusMd,
                border: isOutlined || widget.variant == GlowButtonVariant.ghost
                    ? Border.all(
                        color: _hovered && enabled
                            ? AppColors.tertiary
                            : AppColors.primary.withValues(alpha: 0.6),
                        width: 1.5,
                      )
                    : null,
              boxShadow: isFilled && _hovered && enabled
                  ? [
                      BoxShadow(
                        color: AppColors.primary.withValues(alpha: 0.2),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ]
                  : null,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (widget.icon != null) ...[
                    Icon(
                      widget.icon,
                      size: 18,
                      color: isFilled ? AppColors.onPrimary : AppColors.primary,
                    ),
                    const SizedBox(width: AppSpacing.xs),
                  ],
                  Text(
                    widget.label,
                    style: GoogleFonts.inter(
                      fontSize: widget.compact ? 13 : 15,
                      fontWeight: FontWeight.w600,
                      color:
                          isFilled ? AppColors.onPrimary : AppColors.primary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
