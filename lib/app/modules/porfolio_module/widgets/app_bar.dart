import 'dart:ui';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../theme/app_colors.dart';
import '../porfolio_controller.dart';

class TransparentNavBar extends StatelessWidget {
  const TransparentNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.black.withOpacity(0.6),
            Colors.black.withOpacity(0.4),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      width: 320,
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: GetBuilder<PortfolioController>(
        builder: (controller) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildHoverIconButton(
                // isSelected: controller..value == 0,
                icon: Icons.home_outlined,
                isHovered: controller.isHomeHovered,
                onPressed: () =>
                    controller.scrollToSection(controller.homeKey, 0),
                onHover: controller.setHomeHovered,
              ),
              _buildHoverIconButton(
                icon: Icons.info_outlined,
                isHovered: controller.isAboutHovered,

                onPressed: () =>
                    controller.scrollToSection(controller.aboutKey, 1),
                onHover: controller.setAboutHovered,
              ),
              _buildHoverIconButton(
                // isSelected: controller.selectedSectionIndex.value == 2,
                icon: Icons.work_outlined,
                isHovered: controller.isProjectsHovered,
                onPressed: () =>
                    controller.scrollToSection(controller.projectsKey, 2),
                onHover: controller.setProjectsHovered,
              ),
              _buildHoverIconButton(
                // isSelected: controller.selectedSectionIndex.value == 3,
                icon: Icons.contact_mail_outlined,
                isHovered: controller.isContactHovered,
                onPressed: () =>
                    controller.scrollToSection(controller.contactKey, 3),
                onHover: controller.setContactHovered,
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildHoverIconButton({
    required IconData icon,
    required RxBool isHovered,
    required VoidCallback onPressed,
    required Function(bool) onHover,
  }) {
    return MouseRegion(
      onEnter: (_) => onHover(true),
      onExit: (_) => onHover(false),
      child: Obx(
        () => AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: isHovered.value
                ? AppColors.primary.withOpacity(0.25)
                : Colors.transparent,
            border: isHovered.value
                ? Border.all(
                    color: AppColors.primary.withOpacity(0.3),
                    width: 1,
                  )
                : null,
            boxShadow: isHovered.value
                ? [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(0.1),
                      blurRadius: 8,
                      spreadRadius: 0,
                    ),
                  ]
                : null,
          ),
          child: GestureDetector(
            onTap: onPressed,
            child: Container(
              padding: const EdgeInsets.all(12),
              child: Icon(
                icon,
                color: isHovered.value
                    ? AppColors.onPrimary
                    : AppColors.onSurface.withOpacity(0.8),
                size: 24,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
