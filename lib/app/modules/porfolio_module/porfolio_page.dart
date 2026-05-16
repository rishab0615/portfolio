import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:portfolio/app/modules/porfolio_module/porfolio_controller.dart';
import 'package:portfolio/app/modules/porfolio_module/widgets/app_bar.dart';
import 'package:portfolio/app/theme/app_colors.dart';
import 'package:portfolio/app/theme/app_spacing.dart';
import 'package:portfolio/app/theme/app_assets.dart';
import 'package:portfolio/app/utils/responsive.dart';
import 'package:portfolio/app/widgets/section_divider.dart';
import 'widgets/animated_background.dart';
import 'widgets/contact_section.dart';
import 'widgets/experience_section.dart';
import 'widgets/hero_section.dart';
import 'widgets/projects_section.dart';
import 'widgets/skills_section.dart';

class PortfolioPage extends GetView<PortfolioController> {
  const PortfolioPage({super.key});

  bool _useCustomCursor(BuildContext context) {
    return kIsWeb && !Responsive.isTabletOrSmaller(context);
  }

  @override
  Widget build(BuildContext context) {
    final customCursor = _useCustomCursor(context);
    final showScrollIndicator = !Responsive.isMobile(context);

    return Obx(() {
      return AnimatedOpacity(
        opacity: controller.isPageLoaded.value ? 1 : 0,
        duration: const Duration(milliseconds: 500),
        child: SelectionArea(
          child: MouseRegion(
              cursor: customCursor
                  ? SystemMouseCursors.none
                  : SystemMouseCursors.basic,
              onHover: customCursor
                  ? (e) => controller.setPointer(e.position)
                  : null,
              child: Scaffold(
                body: Stack(
                  children: [
                    const AnimatedBackground(),
                    Transform.scale(
                      scale: MediaQuery.of(context).size.width > 1400 ? 0.86 : 1,
                      child: ScrollConfiguration(
                        behavior: _PortfolioScrollBehavior(),
                        child: RawScrollbar(
                          controller: controller.scrollController,
                          thumbVisibility: showScrollIndicator,
                          trackVisibility: false,
                          thickness: 5,
                          radius: const Radius.circular(8),
                          child: SingleChildScrollView(
                            controller: controller.scrollController,
                            physics: const BouncingScrollPhysics(
                              parent: AlwaysScrollableScrollPhysics(),
                            ),
                            child: Center(
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: Responsive.isMobile(context)
                                      ? 16
                                      : Responsive.isTabletOrSmaller(context)
                                      ? 24
                                      : 0,
                                ),
                                child: ConstrainedBox(
                                  constraints: const BoxConstraints(
                                    maxWidth: 1150,
                                  ),
                                  child: ContentContainer(
                                    padding: EdgeInsets.zero,
                                    child: Column(
                                      children: [
                                        SizedBox(
                                          height: Responsive.isMobile(context)
                                              ? 72
                                              : 88,
                                        ),

                                        HeroSection(homeKey: controller.homeKey),

                                        const SectionDivider(),

                                        SkillsSection(
                                          sectionKey: controller.aboutKey,
                                        ),

                                        const SectionDivider(),

                                        ProjectsSection(
                                          sectionKey: controller.projectsKey,
                                        ),

                                        const SectionDivider(),

                                        ExperienceSection(
                                          sectionKey: controller.experienceKey,
                                        ),

                                        const SectionDivider(),

                                        ContactSection(
                                          sectionKey: controller.contactKey,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      top: 0,
                      left: 0,
                      right: 0,
                      child: PortfolioNavBar(),
                    ),
                    if (showScrollIndicator)
                      Obx(
                        () => Positioned(
                          right: Responsive.horizontalPadding(context) / 2,
                          top: MediaQuery.sizeOf(context).height * 0.35,
                          child: _ScrollProgressIndicator(
                            progress: controller.scrollProgress.value,
                          ),
                        ),
                      ),
                    Positioned(
                      bottom: AppSpacing.lg,
                      right: AppSpacing.lg,
                      child: Obx(
                        () => _ScrollToTopFab(
                          onPressed: controller.scrollToTop,
                          visible: controller.scrollProgress.value > 0.05,
                        ),
                      ),
                    ),
                    if (customCursor)
                      Obx(
                        () => _CustomCursor(
                          position: controller.pointer.value,
                        ),
                      ),
                    Obx(
                      () => controller.isMobileMenuOpen.value
                          ? _MobileMenuOverlay(controller: controller)
                          : const SizedBox.shrink(),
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

class _PortfolioScrollBehavior extends ScrollBehavior {
  @override
  Widget buildScrollbar(
    BuildContext context,
    Widget child,
    ScrollableDetails details,
  ) {
    return child;
  }

  @override
  ScrollPhysics getScrollPhysics(BuildContext context) {
    return const BouncingScrollPhysics(
      parent: AlwaysScrollableScrollPhysics(),
    );
  }
}

class _ScrollProgressIndicator extends StatelessWidget {
  final double progress;

  const _ScrollProgressIndicator({required this.progress});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 4,
      height: 120,
      decoration: BoxDecoration(
        color: AppColors.surface.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Align(
        alignment: Alignment.topCenter,
        child: FractionallySizedBox(
          heightFactor: progress.clamp(0.02, 1.0),
          child: Container(
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.primary, AppColors.tertiary],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
              borderRadius: BorderRadius.circular(4),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.5),
                  blurRadius: 8,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ScrollToTopFab extends StatelessWidget {
  final VoidCallback onPressed;
  final bool visible;

  const _ScrollToTopFab({
    required this.onPressed,
    required this.visible,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      scale: visible ? 1 : 0,
      duration: const Duration(milliseconds: 250),
      child: AnimatedOpacity(
        opacity: visible ? 1 : 0,
        duration: const Duration(milliseconds: 250),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onPressed,
            borderRadius: AppSpacing.radiusMd,
            child: Ink(
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.primary, AppColors.secondary],
                ),
                borderRadius: AppSpacing.radiusMd,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.35),
                    blurRadius: 16,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Padding(
                padding: EdgeInsets.all(12),
                child: Icon(Icons.keyboard_arrow_up, color: Colors.white),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CustomCursor extends StatelessWidget {
  final Offset position;

  const _CustomCursor({required this.position});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: position.dx - 14,
      top: position.dy - 14,
      child: IgnorePointer(
        child: Image.asset(
          AppAssets.cursor,
          width: 28,
          height: 28,
          filterQuality: FilterQuality.high,
          errorBuilder: (_, __, ___) => Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.tertiary, width: 2),
            ),
          ),
        ),
      ),
    );
  }
}

class _MobileMenuOverlay extends StatelessWidget {
  final PortfolioController controller;

  const _MobileMenuOverlay({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        GestureDetector(
          onTap: controller.closeMobileMenu,
          child: Container(color: Colors.black.withValues(alpha: 0.65)),
        ),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(top: 72, left: 16, right: 16),
            child: Align(
              alignment: Alignment.topCenter,
              child: GestureDetector(
                onTap: () {},
                child: ClipRRect(
                  borderRadius: AppSpacing.radiusLg,
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
                    child: Material(
                      color: AppColors.navBarBg,
                      child: const MobileNavMenu(),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
