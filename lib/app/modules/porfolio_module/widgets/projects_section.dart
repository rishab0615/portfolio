import 'package:flutter/material.dart';
import 'package:portfolio/app/theme/app_colors.dart'; // Assuming AppColors is in this path

class ProjectsSection extends StatelessWidget {
  final Key? sectionKey;
  const ProjectsSection({super.key, this.sectionKey});

  @override
  Widget build(BuildContext context) {
    return Container(
      key: sectionKey,
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 24),
      color: Theme.of(context).scaffoldBackgroundColor,
      child: Column(
        children: [
          Text(
            'Recent Projects that Inspire',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineLarge?.copyWith(
              fontSize: 36,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Showcasing innovative mobile solutions built with Flutter',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              fontSize: 18,
              color: AppColors.bodyText,
            ),
          ),
          const SizedBox(height: 60),
          LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth > 1200) {
                return const Row(
                  children: [
                    Expanded(child: ProjectCard(
                      title: 'E-Commerce App',
                      description: 'Full-featured shopping app with payment integration, user authentication, and real-time inventory management.',
                      technologies: ['Flutter', 'Firebase', 'Stripe API'],
                      gradient: LinearGradient(
                        colors: [Color(0xFF059669), Color(0xFF10B981)],
                      ),
                    )),
                    SizedBox(width: 24),
                    Expanded(child: ProjectCard(
                      title: 'Fitness Tracker',
                      description: 'Health monitoring app with workout tracking, nutrition logging, and progress analytics.',
                      technologies: ['Flutter', 'SQLite', 'Charts'],
                      gradient: LinearGradient(
                        colors: [Color(0xFF3B82F6), Color(0xFF1D4ED8)],
                      ),
                    )),
                    SizedBox(width: 24),
                    Expanded(child: ProjectCard(
                      title: 'Social Media App',
                      description: 'Modern social platform with real-time messaging, photo sharing, and community features.',
                      technologies: ['Flutter', 'Node.js', 'Socket.io'],
                      gradient: LinearGradient(
                        colors: [Color(0xFF8B5CF6), Color(0xFF7C3AED)],
                      ),
                    )),
                  ],
                );
              } else {
                return const Column(
                  children: [
                    ProjectCard(
                      title: 'E-Commerce App',
                      description: 'Full-featured shopping app with payment integration, user authentication, and real-time inventory management.',
                      technologies: ['Flutter', 'Firebase', 'Stripe API'],
                      gradient: LinearGradient(
                        colors: [Color(0xFF059669), Color(0xFF10B981)],
                      ),
                    ),
                    SizedBox(height: 24),
                    ProjectCard(
                      title: 'Fitness Tracker',
                      description: 'Health monitoring app with workout tracking, nutrition logging, and progress analytics.',
                      technologies: ['Flutter', 'SQLite', 'Charts'],
                      gradient: LinearGradient(
                        colors: [Color(0xFF3B82F6), Color(0xFF1D4ED8)],
                      ),
                    ),
                    SizedBox(height: 24),
                    ProjectCard(
                      title: 'Social Media App',
                      description: 'Modern social platform with real-time messaging, photo sharing, and community features.',
                      technologies: ['Flutter', 'Node.js', 'Socket.io'],
                      gradient: LinearGradient(
                        colors: [Color(0xFF8B5CF6), Color(0xFF7C3AED)],
                      ),
                    ),
                  ],
                );
              }
            },
          ),
        ],
      ),
    );
  }
}

class ProjectCard extends StatefulWidget {
  final String title;
  final String description;
  final List<String> technologies;
  final Gradient gradient;

  const ProjectCard({
    super.key,
    required this.title,
    required this.description,
    required this.technologies,
    required this.gradient,
  });

  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  bool _isHovered = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.02,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));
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
              height: 320,
              decoration: BoxDecoration(
                gradient: widget.gradient,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(_isHovered ? 0.2 : 0.1),
                    blurRadius: _isHovered ? 20 : 10,
                    spreadRadius: _isHovered ? 2 : 0,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.title,
                      style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                        fontSize: 24,
                        color: AppColors.onPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      widget.description,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppColors.onPrimary.withOpacity(0.9),
                        height: 1.5,
                      ),
                    ),
                    const Spacer(),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: widget.technologies.map((tech) {
                        return Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.onPrimary.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Text(
                            tech,
                            style: const TextStyle(
                              color: AppColors.onPrimary,
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        TextButton.icon(
                          onPressed: () {},
                          icon: const Icon(Icons.launch, color: AppColors.onPrimary),
                          label: const Text(
                            'View Demo',
                            style: TextStyle(color: AppColors.onPrimary),
                          ),
                        ),
                        const SizedBox(width: 16),
                        TextButton.icon(
                          onPressed: () {},
                          icon: const Icon(Icons.code, color: AppColors.onPrimary),
                          label: const Text(
                            'Source Code',
                            style: TextStyle(color: AppColors.onPrimary),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
