import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../data/portfolio_data.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_decorations.dart';
import '../../../theme/app_spacing.dart';
import '../../../utils/clipboard_helper.dart';
import '../../../utils/responsive.dart';
import '../../../utils/url_helper.dart';
import '../../../widgets/glass_card.dart';
import '../../../widgets/glow_button.dart';
import '../../../widgets/scroll_reveal.dart';
import '../../../widgets/section_header.dart';

class ContactSection extends StatelessWidget {
  final Key? sectionKey;

  const ContactSection({super.key, this.sectionKey});

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final vPad = Responsive.sectionVerticalPadding(context);

    return Container(
      key: sectionKey,
      padding: EdgeInsets.only(
        top: vPad,
        bottom: AppSpacing.md,
      ),
      child: Column(
        children: [
          const ScrollReveal(
            child: SectionHeader(
              badge: 'CONTACT',
              title: "Let's Build Something Great",
              subtitle:
                  'Have a project in mind? I\'d love to hear about it. Drop a message and let\'s connect.',
            ),
          ),
          SizedBox(height: Responsive.isMobile(context) ? 40 : 56),
          ScrollReveal(
            index: 1,
            child: LayoutBuilder(
              builder: (context, constraints) {
                if (isMobile) {
                  return const Column(
                    children: [
                      _ContactFormCard(),
                      SizedBox(height: AppSpacing.lg),
                      _ContactInfoPanel(),
                    ],
                  );
                }
                return const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 3, child: _ContactFormCard()),
                    SizedBox(width: AppSpacing.lg),
                    Expanded(flex: 2, child: _ContactInfoPanel()),
                  ],
                );
              },
            ),
          ),
          const SizedBox(height: AppSpacing.xxl),
          Text(
            '© ${DateTime.now().year} ${PortfolioData.name}. Built with Flutter.',
            style: GoogleFonts.inter(
              fontSize: 13,
              color: AppColors.muted,
            ),
          ),
        ],
      ),
    );
  }
}

class _ContactFormCard extends StatefulWidget {
  const _ContactFormCard();

  @override
  State<_ContactFormCard> createState() => _ContactFormCardState();
}

class _ContactFormCardState extends State<_ContactFormCard> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _messageController = TextEditingController();
  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      final subject = Uri.encodeComponent(
        'Portfolio inquiry from ${_nameController.text}',
      );
      final body = Uri.encodeComponent(_messageController.text);
      openUrl(
        'mailto:${PortfolioData.email}?subject=$subject&body=$body',
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Opening your email client…'),
          behavior: SnackBarBehavior.floating,
          margin: EdgeInsets.all(16),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Send a message',
              style: GoogleFonts.spaceGrotesk(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: AppColors.onSurface,
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            _field(
              controller: _nameController,
              label: 'Your name',
              icon: Icons.person_outline,
              validator: (v) =>
                  v == null || v.isEmpty ? 'Please enter your name' : null,
            ),
            const SizedBox(height: AppSpacing.md),
            _field(
              controller: _emailController,
              label: 'Email address',
              icon: Icons.email_outlined,
              keyboardType: TextInputType.emailAddress,
              validator: (v) {
                if (v == null || v.isEmpty) return 'Please enter your email';
                if (!v.contains('@')) return 'Enter a valid email';
                return null;
              },
            ),
            const SizedBox(height: AppSpacing.md),
            _field(
              controller: _messageController,
              label: 'Your message',
              icon: Icons.message_outlined,
              maxLines: 4,
              validator: (v) =>
                  v == null || v.isEmpty ? 'Please enter a message' : null,
            ),
            const SizedBox(height: AppSpacing.lg),
            GlowButton(
              label: 'Send Message',
              icon: Icons.send_rounded,
              onPressed: _submit,
            ),
          ],
        ),
      ),
    );
  }

  Widget _field({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    int maxLines = 1,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,
      validator: validator,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      style: GoogleFonts.inter(color: AppColors.onSurface, fontSize: 14),
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: AppColors.muted, size: 20),
        errorStyle: GoogleFonts.inter(fontSize: 12),
      ),
    );
  }
}

class _ContactInfoPanel extends StatelessWidget {
  const _ContactInfoPanel();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: AppSpacing.radiusXl,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.xl),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.primary.withValues(alpha: 0.25),
                AppColors.secondary.withValues(alpha: 0.15),
              ],
            ),
            borderRadius: AppSpacing.radiusXl,
            border: Border.all(
              color: AppColors.primary.withValues(alpha: 0.3),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Get in touch',
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: AppColors.onSurface,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'I typically respond within 24 hours.',
                style: GoogleFonts.inter(
                  fontSize: 14,
                  color: AppColors.bodyText,
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              _infoTile(
                icon: Icons.email_outlined,
                title: 'Email',
                value: PortfolioData.email,
                onTap: () => openUrl('mailto:${PortfolioData.email}'),
              ),
              const SizedBox(height: AppSpacing.md),
              _infoTile(
                icon: Icons.phone_outlined,
                title: 'Phone',
                value: PortfolioData.phone,
                onTap: () => openUrl('tel:${PortfolioData.phone}'),
              ),
              const SizedBox(height: AppSpacing.md),
              _infoTile(
                icon: Icons.location_on_outlined,
                title: 'Location',
                value: PortfolioData.location,
              ),
              const SizedBox(height: AppSpacing.xl),
              Text(
                'Connect',
                style: GoogleFonts.inter(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.muted,
                  letterSpacing: 1,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Row(
                children: [
                  _SocialButton(
                    icon: Icons.code,
                    label: 'GitHub',
                    onTap: () => openUrl(PortfolioData.githubUrl),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  _SocialButton(
                    icon: Icons.work_outline,
                    label: 'LinkedIn',
                    onTap: () => openUrl(PortfolioData.linkedInUrl),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  _SocialButton(
                    icon: Icons.mail_outline,
                    label: 'Email',
                    onTap: () => openUrl('mailto:${PortfolioData.email}'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoTile({
    required IconData icon,
    required String title,
    required String value,
    VoidCallback? onTap,
  }) {
    return _ContactInfoTile(
      icon: icon,
      title: title,
      value: value,
      onTap: onTap,
    );
  }
}

class _ContactInfoTile extends StatefulWidget {
  final IconData icon;
  final String title;
  final String value;
  final VoidCallback? onTap;

  const _ContactInfoTile({
    required this.icon,
    required this.title,
    required this.value,
    this.onTap,
  });

  @override
  State<_ContactInfoTile> createState() => _ContactInfoTileState();
}

class _ContactInfoTileState extends State<_ContactInfoTile> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: _hovered
                ? AppColors.surface.withValues(alpha: 0.5)
                : Colors.transparent,
            borderRadius: AppSpacing.radiusMd,
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.15),
                  borderRadius: AppSpacing.radiusMd,
                ),
                child: Icon(widget.icon, color: AppColors.tertiary, size: 20),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.title,
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        color: AppColors.muted,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      widget.value,
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        color: AppColors.onSurface,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              if (widget.onTap != null)
                Icon(
                  Icons.arrow_forward_ios,
                  size: 12,
                  color: _hovered ? AppColors.tertiary : AppColors.muted,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SocialButton extends StatefulWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _SocialButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  State<_SocialButton> createState() => _SocialButtonState();
}

class _SocialButtonState extends State<_SocialButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: _hovered
                ? AppColors.primary.withValues(alpha: 0.25)
                : AppColors.surface.withValues(alpha: 0.4),
            borderRadius: AppSpacing.radiusMd,
            border: Border.all(
              color: _hovered
                  ? AppColors.tertiary.withValues(alpha: 0.5)
                  : AppColors.onSurface.withValues(alpha: 0.1),
            ),
            boxShadow: _hovered
                ? AppDecorations.glow(AppColors.primary, blur: 12, opacity: 0.2)
                : null,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                widget.icon,
                size: 18,
                color: _hovered ? AppColors.tertiary : AppColors.bodyText,
              ),
              const SizedBox(width: 6),
              Text(
                widget.label,
                style: GoogleFonts.inter(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: _hovered ? AppColors.onSurface : AppColors.bodyText,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
