import 'package:flutter/material.dart';
import 'package:portfolio/app/theme/app_colors.dart';

class ContactSection extends StatelessWidget {
  final Key? sectionKey;
  const ContactSection({super.key, this.sectionKey});

  @override
  Widget build(BuildContext context) {
    return Container(
      key: sectionKey,
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 24),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.primary, AppColors.secondary],
        ),
      ),
      child: Column(
        children: [
          Text(
            'Let\'s Build Something Amazing Together',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineLarge?.copyWith(
              fontSize: 36,
              color: AppColors.onPrimary,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Ready to bring your mobile app idea to life? Let\'s discuss your project.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              fontSize: 18,
              color: AppColors.onPrimary.withOpacity(0.9),
            ),
          ),
          const SizedBox(height: 60),
          LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth > 800) {
                return const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ContactCard(
                      icon: Icons.email,
                      title: 'Email',
                      subtitle: 'rehnirishab@gmail.com',
                      action: 'Send Email',
                    ),
                    SizedBox(width: 32),
                    ContactCard(
                      icon: Icons.phone,
                      title: 'Phone',
                      subtitle: '+91 8360969808',
                      action: 'Call Now',
                    ),
                    SizedBox(width: 32),
                    ContactCard(
                      icon: Icons.location_on,
                      title: 'Location',
                      subtitle: 'Mohali, Punjab, India',
                      action: 'View Map',
                    ),
                  ],
                );
              } else {
                return const Column(
                  children: [
                    ContactCard(
                      icon: Icons.email,
                      title: 'Email',
                      subtitle: 'rehnirishab@gmail.com',
                      action: 'Send Email',
                    ),
                    SizedBox(height: 24),
                    ContactCard(
                      icon: Icons.phone,
                      title: 'Phone',
                      subtitle: '+91 8360969808',
                      action: 'Call Now',
                    ),
                    SizedBox(height: 24),
                    ContactCard(
                      icon: Icons.location_on,
                      title: 'Location',
                      subtitle: 'Mohali, Punjab, India.',
                      action: 'View Map',
                    ),
                  ],
                );
              }
            },
          ),
          const SizedBox(height: 60),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.link, color: AppColors.onPrimary),
                iconSize: 32,
              ),
              const SizedBox(width: 24),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.code, color: AppColors.onPrimary),
                iconSize: 32,
              ),
              const SizedBox(width: 24),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.work, color: AppColors.onPrimary),
                iconSize: 32,
              ),
            ],
          ),
          const SizedBox(height: 40),
          Text(
            '© 2025 Flutter Developer Portfolio. Built with Flutter.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.onPrimary.withOpacity(0.7),
            ),
          ),
        ],
      ),
    );
  }
}

class ContactCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String action;

  const ContactCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.action,
  });

  @override
  State<ContactCard> createState() => _ContactCardState();
}

class _ContactCardState extends State<ContactCard>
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
              width: 240,
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                color: AppColors.surface.withOpacity(0.8),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: AppColors.onSurface.withOpacity(0.2),
                  width: 1,
                ),
                boxShadow: _isHovered
                    ? [
                        BoxShadow(
                          color: AppColors.onSurface.withOpacity(0.1),
                          blurRadius: 20,
                          spreadRadius: 2,
                        ),
                      ]
                    : null,
              ),
              child: Column(
                children: [
                  Icon(widget.icon, size: 48, color: AppColors.onPrimary),
                  const SizedBox(height: 16),
                  Text(
                    widget.title,
                    style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                      fontSize: 20,
                      color: AppColors.onPrimary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.subtitle,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.onPrimary.withOpacity(0.8),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      widget.action,
                      style: const TextStyle(
                        color: AppColors.onPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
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
