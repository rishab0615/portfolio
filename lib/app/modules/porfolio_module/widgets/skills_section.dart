import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';

class SkillsSection extends StatelessWidget {
  final Key? sectionKey;
  const SkillsSection({super.key, this.sectionKey});

  @override
  Widget build(BuildContext context) {
    return Container(
      key: sectionKey,
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 24),
      child: Column(
        children: [
          Text(
            'Expertise in Dart, Flutter, and UI/UX Design',
            textAlign: TextAlign.center,
            style: Theme.of(
              context,
            ).textTheme.headlineLarge?.copyWith(fontSize: 36),
          ),
          const SizedBox(height: 16),
          Text(
            'Building robust mobile applications with modern technologies',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              fontSize: 18,
              color: AppColors.bodyText,
            ),
          ),
          const SizedBox(height: 60),
          LayoutBuilder(
            builder: (context, constraints) {
              final crossAxisCount = constraints.maxWidth > 800 ? 4 : 2;
              return GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: crossAxisCount,
                crossAxisSpacing: 24,
                mainAxisSpacing: 24,
                childAspectRatio: 1.2,
                children: const [
                  SkillCard(
                    name: "icons/flutter_icon.png",
                    title: 'Flutter',
                    description: 'Cross-platform mobile and web development',
                    color: Color(0xFF02569B),
                  ),
                  SkillCard(
                    name: "icons/dart_icon.png",
                    title: 'Dart',
                    description: 'Modern programming language',
                    color: Color(0xF05105C2),
                  ),
                  SkillCard(
                    name: "icons/uiux_icon.png",
                    title: 'UI/UX Design',
                    description: 'User-centered design principles',
                    color: Color(0xFF059669),
                  ),
                  SkillCard(
                    name: "icons/firebase_icon.png",
                    title: 'Firebase',
                    description:
                        'Backend integration & data management with Firebase',
                    color: Color(0xFF10B981),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class SkillCard extends StatefulWidget {
  final String name;
  final String title;
  final String description;
  final Color color;

  const SkillCard({
    super.key,
    required this.name,
    required this.title,
    required this.description,
    required this.color,
  });

  @override
  State<SkillCard> createState() => _SkillCardState();
}

class _SkillCardState extends State<SkillCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  bool _isHovered = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.05,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) {
        setState(() => _isHovered = true);
        _controller.forward();
      },
      onExit: (_) {
        setState(() => _isHovered = false);
        _controller.reverse();
      },
      child: AnimatedBuilder(
        animation: _scaleAnimation,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Theme.of(context).cardTheme.color,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: _isHovered
                        ? widget.color.withOpacity(0.2)
                        : Colors.black.withOpacity(0.1),
                    blurRadius: _isHovered ? 20 : 10,
                    spreadRadius: _isHovered ? 2 : 0,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(widget.name),
                  const SizedBox(height: 16),
                  Text(
                    widget.title,
                    style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.description,
                    textAlign: TextAlign.center,
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium?.copyWith(color: AppColors.bodyText),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
