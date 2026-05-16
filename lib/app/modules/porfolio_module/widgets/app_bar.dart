import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../data/portfolio_data.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_spacing.dart';
import '../../../utils/responsive.dart';
import '../../../utils/url_helper.dart';
import '../../../widgets/glow_button.dart';
import '../porfolio_controller.dart';

class PortfolioNavBar extends StatelessWidget {
  const PortfolioNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<PortfolioController>();
    final isMobile = Responsive.isMobile(context);

    return Obx(() {
      final scrolled = controller.isNavScrolled.value;

      return AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
        margin: EdgeInsets.symmetric(
          horizontal: Responsive.horizontalPadding(context),
          vertical: AppSpacing.md,
        ),
        child: ClipRRect(
          borderRadius: AppSpacing.radiusXl,
          child: BackdropFilter(
            filter: ImageFilter.blur(
              sigmaX: scrolled ? 20 : 12,
              sigmaY: scrolled ? 20 : 12,
            ),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: EdgeInsets.symmetric(
                horizontal: isMobile ? AppSpacing.md : AppSpacing.lg,
                vertical: AppSpacing.sm,
              ),
              decoration: BoxDecoration(
                color: scrolled
                    ? AppColors.navBarBg
                    : AppColors.surface.withValues(alpha: 0.35),
                borderRadius: AppSpacing.radiusXl,
                border: Border.all(
                  color: scrolled
                      ? AppColors.primary.withValues(alpha: 0.25)
                      : AppColors.glassBorder,
                ),
                boxShadow: scrolled
                    ? [
                        BoxShadow(
                          color: AppColors.primary.withValues(alpha: 0.12),
                          blurRadius: 24,
                          offset: const Offset(0, 8),
                        ),
                      ]
                    : null,
              ),
              child: Row(
                children: [
                  _BrandMark(),
                  const Spacer(),
                  if (!isMobile) ...[
                    ...PortfolioData.navItems.map((item) {
                      return _NavLink(
                        item: item,
                        isActive:
                            controller.selectedSectionIndex.value ==
                            item.sectionIndex,
                        onTap: () => controller.scrollToSectionByIndex(
                          item.sectionIndex,
                        ),
                      );
                    }),
                    const SizedBox(width: AppSpacing.sm),
                    _NavIconButton(
                      icon: Icons.code,
                      tooltip: 'GitHub',
                      onTap: () => openUrl(PortfolioData.githubUrl),
                    ),
                    _NavIconButton(
                      icon: Icons.work_outline,
                      tooltip: 'LinkedIn',
                      onTap: () => openUrl(PortfolioData.linkedInUrl),
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    GlowButton(
                      label: 'Hire Me',
                      icon: Icons.mail_outline,
                      compact: true,
                      onPressed: () => controller.scrollToSectionByIndex(4),
                    ),
                  ] else
                    IconButton(
                      onPressed: controller.toggleMobileMenu,
                      icon: Obx(
                        () => Icon(
                          controller.isMobileMenuOpen.value
                              ? Icons.close
                              : Icons.menu_rounded,
                          color: AppColors.onSurface,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }
}

class _BrandMark extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [AppColors.primary, AppColors.secondary],
            ),
            borderRadius: AppSpacing.radiusMd,
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.35),
                blurRadius: 12,
              ),
            ],
          ),
          child: const Icon(Icons.code, color: Colors.white, size: 20),
        ),
        if (!Responsive.isMobile(context)) ...[
          const SizedBox(width: AppSpacing.sm),
          Text(
            'Rishab',
            style: GoogleFonts.spaceGrotesk(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: AppColors.onSurface,
            ),
          ),
        ],
      ],
    );
  }
}

class _NavLink extends StatefulWidget {
  final NavItem item;
  final bool isActive;
  final VoidCallback onTap;

  const _NavLink({
    required this.item,
    required this.isActive,
    required this.onTap,
  });

  @override
  State<_NavLink> createState() => _NavLinkState();
}

class _NavLinkState extends State<_NavLink> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final active = widget.isActive;
    final highlight = active || _hovered;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: MouseRegion(
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: GestureDetector(
          onTap: widget.onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: highlight
                  ? AppColors.primary.withValues(alpha: active ? 0.2 : 0.1)
                  : Colors.transparent,
              borderRadius: AppSpacing.radiusMd,
              border: active
                  ? Border.all(
                      color: AppColors.primary.withValues(alpha: 0.4),
                    )
                  : null,
            ),
            child: Row(
              children: [
                Icon(
                  widget.item.icon,
                  size: 16,
                  color: highlight ? AppColors.tertiary : AppColors.muted,
                ),
                const SizedBox(width: 6),
                Text(
                  widget.item.label,
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    fontWeight: active ? FontWeight.w600 : FontWeight.w500,
                    color: highlight ? AppColors.onSurface : AppColors.muted,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class MobileNavMenu extends StatelessWidget {
  const MobileNavMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<PortfolioController>();

    return Obx(
      () => Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: PortfolioData.navItems.map((item) {
          final isActive =
              controller.selectedSectionIndex.value == item.sectionIndex;
          return Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () => controller.scrollToSectionByIndex(item.sectionIndex),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.lg,
                  vertical: AppSpacing.md,
                ),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: AppColors.onSurface.withValues(alpha: 0.06),
                    ),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      item.icon,
                      color: isActive ? AppColors.tertiary : AppColors.muted,
                      size: 20,
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Text(
                      item.label,
                      style: GoogleFonts.inter(
                        fontSize: 16,
                        fontWeight:
                            isActive ? FontWeight.w600 : FontWeight.w500,
                        color: isActive
                            ? AppColors.onSurface
                            : AppColors.bodyText,
                      ),
                    ),
                    const Spacer(),
                    if (isActive)
                      Container(
                        width: 6,
                        height: 6,
                        decoration: const BoxDecoration(
                          color: AppColors.tertiary,
                          shape: BoxShape.circle,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _NavIconButton extends StatefulWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  const _NavIconButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  @override
  State<_NavIconButton> createState() => _NavIconButtonState();
}

class _NavIconButtonState extends State<_NavIconButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: widget.tooltip,
      child: MouseRegion(
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: GestureDetector(
          onTap: widget.onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: _hovered
                  ? AppColors.primary.withValues(alpha: 0.15)
                  : Colors.transparent,
              borderRadius: AppSpacing.radiusMd,
            ),
            child: Icon(
              widget.icon,
              size: 18,
              color: _hovered ? AppColors.tertiary : AppColors.muted,
            ),
          ),
        ),
      ),
    );
  }
}

typedef TransparentNavBar = PortfolioNavBar;
