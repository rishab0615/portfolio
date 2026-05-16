import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../data/portfolio_data.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_spacing.dart';
import '../../../utils/responsive.dart';
import '../../../widgets/scroll_reveal.dart';
import '../../../widgets/section_header.dart';

class ExperienceSection extends StatelessWidget {
  final Key? sectionKey;

  const ExperienceSection({super.key, this.sectionKey});

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final vPad = Responsive.sectionVerticalPadding(context);

    return Container(
      key: sectionKey,
      padding: EdgeInsets.symmetric(vertical: vPad),
      child: Column(
        children: [
          const ScrollReveal(
            child: SectionHeader(
              badge: 'EXPERIENCE',
              title: 'Professional Journey',
              subtitle:
                  '1.6+ years in software development across consulting, product teams & freelance',
            ),
          ),
          SizedBox(height: Responsive.isMobile(context) ? 40 : 56),
          ...PortfolioData.experiences.asMap().entries.map((entry) {
            final index = entry.key;
            final item = entry.value;
            final isLast = index == PortfolioData.experiences.length - 1;

            return ScrollReveal(
              index: index,
              child: Padding(
                padding: EdgeInsets.only(bottom: isLast ? 0 : AppSpacing.xl),
                child: _TimelineItem(
                  experience: item,
                  isLast: isLast,
                  alignLeft: isMobile || index.isEven,
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _TimelineItem extends StatelessWidget {
  final ExperienceItem experience;
  final bool isLast;
  final bool alignLeft;

  const _TimelineItem({
    required this.experience,
    required this.isLast,
    required this.alignLeft,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    if (isMobile) {
      return _TimelineCard(experience: experience);
    }

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: alignLeft
                ? _TimelineCard(experience: experience)
                : const SizedBox.shrink(),
          ),
          _TimelineAxis(isLast: isLast),
          Expanded(
            child: alignLeft
                ? const SizedBox.shrink()
                : _TimelineCard(experience: experience),
          ),
        ],
      ),
    );
  }
}

class _TimelineAxis extends StatelessWidget {
  final bool isLast;

  const _TimelineAxis({required this.isLast});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 48,
      child: Column(
        children: [
          Container(
            width: 16,
            height: 16,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                colors: [AppColors.primary, AppColors.tertiary],
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.5),
                  blurRadius: 12,
                ),
              ],
            ),
          ),
          if (!isLast)
            Expanded(
              child: Container(
                width: 2,
                margin: const EdgeInsets.symmetric(vertical: 4),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      AppColors.primary.withValues(alpha: 0.6),
                      AppColors.tertiary.withValues(alpha: 0.2),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _TimelineCard extends StatefulWidget {
  final ExperienceItem experience;

  const _TimelineCard({required this.experience});

  @override
  State<_TimelineCard> createState() => _TimelineCardState();
}

class _TimelineCardState extends State<_TimelineCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final exp = widget.experience;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: Transform.translate(
        offset: Offset(0, _hovered ? -4 : 0),
        child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        margin: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
        padding: const EdgeInsets.all(AppSpacing.xl),
        decoration: BoxDecoration(
          color: AppColors.surface.withValues(alpha: _hovered ? 0.95 : 0.7),
          borderRadius: AppSpacing.radiusLg,
          border: Border.all(
            color: _hovered
                ? AppColors.primary.withValues(alpha: 0.4)
                : AppColors.onSurface.withValues(alpha: 0.08),
          ),
          boxShadow: _hovered
              ? [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.15),
                    blurRadius: 24,
                    offset: const Offset(0, 8),
                  ),
                ]
              : null,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    exp.title,
                    style: GoogleFonts.spaceGrotesk(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: AppColors.onSurface,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.tertiary.withValues(alpha: 0.12),
                    borderRadius: AppSpacing.radiusPill,
                  ),
                  child: Text(
                    exp.period,
                    style: GoogleFonts.inter(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: AppColors.tertiary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              exp.company,
              style: GoogleFonts.inter(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              exp.description,
              style: GoogleFonts.inter(
                fontSize: 14,
                color: AppColors.bodyText,
                height: 1.6,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            ...exp.achievements.map(
              (a) => Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.check_circle_outline,
                      size: 16,
                      color: AppColors.tertiary.withValues(alpha: 0.9),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Text(
                        a,
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          color: AppColors.bodyText,
                          height: 1.45,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      ),
    );
  }
}
