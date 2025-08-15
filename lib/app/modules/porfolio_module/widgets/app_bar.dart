import 'dart:ui';
import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';

class TransparentNavBar extends StatelessWidget {
  const TransparentNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.black.withOpacity(0.3),
                Colors.black.withOpacity(0.2),
              ],
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          width: 320,
          margin: EdgeInsets.all(16),
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _HoverIconButton(
                icon: Icons.home_outlined,
                onPressed: () {

                },
              ),
              _HoverIconButton(
                icon: Icons.info_outlined,
                onPressed: () {

                },
              ),
              _HoverIconButton(
                icon: Icons.work_outlined,
                onPressed: () {

                },
              ),
              _HoverIconButton(
                icon: Icons.contact_mail_outlined,
                onPressed: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HoverIconButton extends StatefulWidget {
  final IconData icon;
  final VoidCallback onPressed;

  const _HoverIconButton({
    required this.icon,
    required this.onPressed,
  });

  @override
  State<_HoverIconButton> createState() => _HoverIconButtonState();
}

class _HoverIconButtonState extends State<_HoverIconButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: _isHovered
              ? Colors.white.withOpacity(0.25)
              : Colors.transparent,
          border: _isHovered
              ? Border.all(color: Colors.white.withOpacity(0.3), width: 1)
              : null,
          boxShadow: _isHovered
              ? [
            BoxShadow(
              color: Colors.white.withOpacity(0.1),
              blurRadius: 8,
              spreadRadius: 0,
            ),
          ]
              : null,
        ),
        child: IconButton(
          icon: Icon(
            widget.icon,
            color: _isHovered ? Colors.white : Colors.white.withOpacity(0.8),
            size: 24,
          ),
          onPressed: widget.onPressed,
          splashColor: Colors.transparent,
          hoverColor: Colors.transparent,
        ),
      ),
    );
  }
}