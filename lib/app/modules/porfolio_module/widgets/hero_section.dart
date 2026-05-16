import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';

import '../../../data/portfolio_data.dart';
import '../../../theme/app_assets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_decorations.dart';
import '../../../theme/app_spacing.dart';
import '../../../widgets/scroll_hint.dart';
import '../../../utils/responsive.dart';
import '../../../utils/url_helper.dart';
import '../../../widgets/glow_button.dart';
import '../porfolio_controller.dart';

class HeroSection extends StatefulWidget {
  final GlobalKey homeKey;

  const HeroSection({super.key, required this.homeKey});

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection>
    with TickerProviderStateMixin {
  late AnimationController _entranceController;
  late AnimationController _glowController;
  late AnimationController _roleController;
  int _roleIndex = 0;

  @override
  void initState() {
    super.initState();
    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..forward();

    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);

    _roleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    _cycleRoles();
  }

  void _cycleRoles() async {
    while (mounted) {
      await Future.delayed(const Duration(seconds: 3));
      if (!mounted) return;
      await _roleController.forward();
      setState(() {
        _roleIndex = (_roleIndex + 1) % PortfolioData.roles.length;
      });
      await _roleController.reverse();
    }
  }

  @override
  void dispose() {
    _entranceController.dispose();
    _glowController.dispose();
    _roleController.dispose();
    super.dispose();
  }

  void _scrollToContact() {
    final controller = Get.find<PortfolioController>();
    controller.scrollToSectionByIndex(4);
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final isTablet = Responsive.of(context) == ScreenSize.tablet;
    final screenHeight = MediaQuery.sizeOf(context).height;
    final minHeight = isMobile ? screenHeight * 0.88 : screenHeight * 0.92;

    return Container(
      key: widget.homeKey,
      constraints: BoxConstraints(minHeight: minHeight),
      child: FadeTransition(
        opacity: CurvedAnimation(
          parent: _entranceController,
          curve: Curves.easeOut,
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Stack(
              children: [
                Positioned(
                  left: isMobile ? -80 : 0,
                  top: isMobile ? 40 : 80,
                  child: AnimatedBuilder(
                    animation: _glowController,
                    builder: (context, _) {
                      return Container(
                        width: isMobile ? 280 : 420,
                        height: isMobile ? 280 : 420,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(
                            colors: [
                              AppColors.primary.withValues(
                                alpha: 0.25 + _glowController.value * 0.1,
                              ),
                              AppColors.secondary.withValues(alpha: 0.08),
                              Colors.transparent,
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: Responsive.sectionVerticalPadding(context) / 2,
                  ),
                  child: isMobile || isTablet
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildTextContent(context, isMobile),
                            SizedBox(height: isMobile ? 32 : 40),
                            _buildVisual(context, isMobile),
                          ],
                        )
                      : Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              flex: 3,
                              child: _buildTextContent(context, isMobile),
                            ),
                            const SizedBox(width: 48),
                            Expanded(
                              flex: 2,
                              child: _buildVisual(context, isMobile),
                            ),
                          ],
                        ),
                ),
                if (!isMobile)
                  const Positioned(
                    bottom: 24,
                    left: 0,
                    right: 0,
                    child: Center(child: ScrollHint()),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildTextContent(BuildContext context, bool isMobile) {
    final displaySize = Responsive.scaledFont(
      context,
      mobile: 32,
      tablet: 40,
      desktop: 52,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.xs,
          ),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.1),
            borderRadius: AppSpacing.radiusPill,
            border: Border.all(
              color: AppColors.primary.withValues(alpha: 0.25),
            ),
          ),
          child: Text(
            '${PortfolioData.yearsExperience} experience · Open to opportunities',
            style: GoogleFonts.inter(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: AppColors.tertiary,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        Text(
          "Hi, I'm",
          style: GoogleFonts.inter(
            fontSize: Responsive.scaledFont(
              context,
              mobile: 16,
              tablet: 18,
              desktop: 20,
            ),
            color: AppColors.bodyText,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        ShaderMask(
          shaderCallback: (bounds) =>
              AppDecorations.primaryGradient.createShader(bounds),
          child: Text(
            PortfolioData.name,
            style: GoogleFonts.spaceGrotesk(
              fontSize: displaySize,
              fontWeight: FontWeight.w700,
              color: Colors.white,
              height: 1.05,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        SizedBox(
          height: Responsive.scaledFont(
            context,
            mobile: 28,
            tablet: 32,
            desktop: 40,
          ) * 1.2,
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 400),
            transitionBuilder: (child, animation) {
              return FadeTransition(
                opacity: animation,
                child: SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(0, 0.3),
                    end: Offset.zero,
                  ).animate(animation),
                  child: child,
                ),
              );
            },
            child: Text(
              PortfolioData.roles[_roleIndex],
              key: ValueKey(_roleIndex),
              style: GoogleFonts.spaceGrotesk(
                fontSize: Responsive.scaledFont(
                  context,
                  mobile: 22,
                  tablet: 26,
                  desktop: 32,
                ),
                fontWeight: FontWeight.w600,
                color: AppColors.onSurface.withValues(alpha: 0.85),
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: isMobile ? double.infinity : 520,
          ),
          child: Text(
            PortfolioData.bio,
            style: GoogleFonts.inter(
              fontSize: Responsive.scaledFont(
                context,
                mobile: 15,
                tablet: 16,
                desktop: 18,
              ),
              color: AppColors.bodyText,
              height: 1.65,
            ),
          ),
        ),
        SizedBox(height: isMobile ? AppSpacing.lg : AppSpacing.xl),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [
            _StatChip(icon: Icons.work_outline, label: PortfolioData.title),
            _StatChip(icon: Icons.location_on_outlined, label: 'Mohali, IN'),
            _StatChip(
              icon: Icons.hub_outlined,
              label: '${PortfolioData.skills.length}+ core skills',
            ),
          ],
        ),
        SizedBox(height: isMobile ? AppSpacing.lg : AppSpacing.xl),
        Wrap(
          spacing: AppSpacing.md,
          runSpacing: AppSpacing.md,
          children: [
            GlowButton(
              label: PortfolioData.cvUrl.isNotEmpty ? 'Download CV' : 'LinkedIn',
              icon: PortfolioData.cvUrl.isNotEmpty
                  ? Icons.download_rounded
                  : Icons.work_outline,
              onPressed: PortfolioData.cvUrl.isNotEmpty
                  ? () => openUrl(PortfolioData.cvUrl)
                  : () => openUrl(PortfolioData.linkedInUrl),
            ),
            GlowButton(
              label: 'Contact Me',
              icon: Icons.mail_outline,
              variant: GlowButtonVariant.outlined,
              onPressed: _scrollToContact,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildVisual(BuildContext context, bool isMobile) {
    return Center(
      child: Stack(
        alignment: Alignment.center,
        children: [
          AnimatedBuilder(
            animation: _glowController,
            builder: (context, _) {
              return Container(
                width: isMobile ? 220 : 320,
                height: isMobile ? 220 : 320,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.secondary.withValues(
                        alpha: 0.2 + _glowController.value * 0.15,
                      ),
                      blurRadius: 60,
                      spreadRadius: 10,
                    ),
                  ],
                ),
              );
            },
          ),
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: SizedBox(
              width: isMobile ? 240 : 340,
              height: isMobile ? 240 : 340,
              child: Lottie.asset(
                AppAssets.animationCoding,
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) => _fallbackVisual(isMobile),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _fallbackVisual(bool isMobile) {
    return Container(
      width: isMobile ? 200 : 280,
      height: isMobile ? 200 : 280,
      decoration: BoxDecoration(
        gradient: AppDecorations.primaryGradient,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.3),
        ),
      ),
      child: Icon(
        Icons.terminal,
        size: isMobile ? 64 : 96,
        color: Colors.white.withValues(alpha: 0.9),
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _StatChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface.withValues(alpha: 0.5),
        borderRadius: AppSpacing.radiusPill,
        border: Border.all(
          color: AppColors.onSurface.withValues(alpha: 0.08),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: AppColors.tertiary),
          const SizedBox(width: 6),
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 11,
              color: AppColors.bodyText,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
