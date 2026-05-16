import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../data/portfolio_data.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_spacing.dart';
import '../../../utils/responsive.dart';
import '../../../widgets/glass_card.dart';
import '../../../widgets/scroll_reveal.dart';
import '../../../widgets/section_header.dart';
import '../../../widgets/skill_icon.dart';

class SkillsSection extends StatelessWidget {
  final Key? sectionKey;

  const SkillsSection({super.key, this.sectionKey});

  @override
  Widget build(BuildContext context) {
    final columns = Responsive.skillColumns(context);
    final vPad = Responsive.sectionVerticalPadding(context);
    final isMobile = Responsive.isMobile(context);

    return Container(
      key: sectionKey,
      padding: EdgeInsets.symmetric(vertical: vPad),
      child: Column(
        children: [
          const ScrollReveal(
            child: SectionHeader(
              badge: 'SKILLS',
              title: 'Technologies I Work With',
              subtitle:
                  'Flutter · Dart · Firebase · MVVM · APIs · Payments · CI/CD · Web',
            ),
          ),
          SizedBox(height: isMobile ? 24 : 32),
          LayoutBuilder(
            builder: (context, constraints) {
              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: columns,
                  crossAxisSpacing: AppSpacing.md,
                  mainAxisSpacing: AppSpacing.sm,
                  childAspectRatio: Responsive.skillCardAspectRatio(columns),
                ),
                itemCount: PortfolioData.skills.length,
                itemBuilder: (context, index) {
                  return ScrollReveal(
                    index: index,
                    child: SkillCard(skill: PortfolioData.skills[index]),
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}

class SkillCard extends StatelessWidget {
  final SkillItem skill;

  const SkillCard({super.key, required this.skill});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      glowColor: skill.color,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.md,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SkillIconBox(
            accent: skill.color,
            icon: SkillIcon(
              assetPath: skill.assetPath,
              fallback: skill.icon,
              color: skill.color,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            skill.title,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.spaceGrotesk(
              fontSize: Responsive.isMobile(context) ? 15 : 17,
              fontWeight: FontWeight.w600,
              color: AppColors.onSurface,
              height: 1.2,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            skill.description,
            textAlign: TextAlign.center,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.inter(
              fontSize: 11,
              color: AppColors.bodyText,
              height: 1.45,
            ),
          ),
        ],
      ),
    );
  }
}
