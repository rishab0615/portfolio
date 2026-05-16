import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../data/portfolio_data.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_spacing.dart';
import '../../../utils/responsive.dart';
import '../../../utils/url_helper.dart';
import '../../../widgets/glow_button.dart';
import '../../../widgets/scroll_reveal.dart';
import '../../../widgets/section_header.dart';

class ProjectsSection extends StatelessWidget {
  final Key? sectionKey;

  const ProjectsSection({super.key, this.sectionKey});

  @override
  Widget build(BuildContext context) {
    final columns = Responsive.projectColumns(context);
    final vPad = Responsive.sectionVerticalPadding(context);

    return Container(
      key: sectionKey,
      padding: EdgeInsets.symmetric(vertical: vPad),
      child: Column(
        children: [
          const ScrollReveal(
            child: SectionHeader(
              badge: 'PROJECTS',
              title: 'Featured Work',
              subtitle:
                  'A selection of apps and products built with Flutter — from concept to production',
            ),
          ),
          SizedBox(height: Responsive.isMobile(context) ? 20 : 28),
          LayoutBuilder(
            builder: (context, constraints) {
              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: columns,
                  crossAxisSpacing: AppSpacing.md,
                  mainAxisSpacing: AppSpacing.sm,
                  childAspectRatio: columns == 1 ? 0.82 : 0.78,
                ),
                itemCount: PortfolioData.projects.length,
                itemBuilder: (context, index) {
                  return ScrollReveal(
                    index: index,
                    child: ProjectCard(project: PortfolioData.projects[index],isWide:PortfolioData.projects[index].iswide,),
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

class ProjectCard extends StatefulWidget {
  final ProjectItem project;
  final bool isWide;

  const ProjectCard({
    required this.isWide,
    super.key,
    required this.project,
  });

  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final project = widget.project;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
        transform: Matrix4.identity()
          ..translate(0.0, _hovered ? -6.0 : 0.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          color: AppColors.surface,
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.06),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.25),
              blurRadius: _hovered ? 22 : 14,
              offset: Offset(0, _hovered ? 10 : 6),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _TopPreview(
                project: project,
                isWide: widget.isWide,
                hovered: _hovered,
              ),

              Padding(
                padding: const EdgeInsets.all(9),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// TITLE
                    Text(
                      project.title,
                      style: GoogleFonts.spaceGrotesk(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: AppColors.onSurface,
                      ),
                    ),

                    const SizedBox(height: 10),

                    /// DESCRIPTION
                    Text(
                      project.description,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        height: 1.6,
                        color: AppColors.bodyText,
                      ),
                    ),

                    const SizedBox(height: 18),

                    /// TECH STACK
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: project.technologies
                          .map((e) => _techChip(e))
                          .toList(),
                    ),

                    const SizedBox(height: 20),

                    /// BUTTONS
                    Row(
                      children: [
                        if (project.liveUrl != null)
                          GlowButton(
                            label: 'Live Demo',
                            icon: Icons.open_in_new,
                            onPressed: () {
                              openUrl(project.liveUrl!);
                            },
                          ),

                        if (project.liveUrl != null)
                          const SizedBox(width: 12),

                        GlowButton(
                          label: 'GitHub',
                          icon: Icons.code,
                          variant: GlowButtonVariant.ghost,
                          onPressed: project.githubUrl != null
                              ? () {
                            openUrl(project.githubUrl!);
                          }
                              : null,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _techChip(String tech) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 7,
      ),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.18),
        ),
      ),
      child: Text(
        tech,
        style: GoogleFonts.inter(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: AppColors.tertiary,
        ),
      ),
    );
  }
}

class _TopPreview extends StatelessWidget {
  final ProjectItem project;
  final bool hovered;
  final bool isWide;

  const _TopPreview({
    required this.isWide,
    required this.project,
    required this.hovered,
  });

  @override
  Widget build(BuildContext context) {
    final hasImage = project.imageAsset != null;

    return Container(
      height: 220,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            project.gradientColors.first.withValues(alpha: 0.35),
            AppColors.background,
            AppColors.surface,
          ],
        ),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            top: -20,
            right: -20,
            child: Icon(
              project.mockupIcon,
              size: 140,
              color: Colors.white.withValues(alpha: 0.05),
            ),
          ),

          AnimatedScale(
            duration: const Duration(milliseconds: 300),
            scale: hovered ? 1.04 : 1,
            child: hasImage
                ? Container(
            padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(26),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.35),
                    blurRadius: 18,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Image.asset(
                  project.imageAsset!,
                  fit: BoxFit.contain,
                ),
              ),
            )
                : _fallbackMockup(),
          ),
        ],
      ),
    );
  }

  Widget _fallbackMockup() {
    return Container(
      width: 220,
      height: 130,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        color: AppColors.background.withValues(alpha: 0.75),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.08),
        ),
      ),
      child: Column(
        children: [
          Container(
            height: 30,
            padding: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(22),
              ),
            ),
            child: Row(
              children: [
                _dot(Colors.redAccent),
                const SizedBox(width: 5),
                _dot(Colors.orangeAccent),
                const SizedBox(width: 5),
                _dot(Colors.greenAccent),

                const Spacer(),

                Icon(
                  project.mockupIcon,
                  size: 15,
                  color: AppColors.muted,
                ),
              ],
            ),
          ),

          Expanded(
            child: Center(
              child: Icon(
                project.mockupIcon,
                size: 46,
                color: project.gradientColors.first,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _dot(Color color) {
    return Container(
      width: 8,
      height: 8,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }
}
