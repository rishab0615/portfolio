import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:portfolio/app/modules/porfolio_module/porfolio_controller.dart';
import 'package:portfolio/app/modules/porfolio_module/widgets/app_bar.dart';
import 'widgets/hero_section.dart';
import 'widgets/skills_section.dart';
import 'widgets/projects_section.dart';
import 'widgets/experience_section.dart';
import 'widgets/contact_section.dart';
import 'widgets/animated_background.dart';

class PortfolioPage extends StatelessWidget {
  const PortfolioPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PortfolioController>(
      init: PortfolioController(),
      builder: (controller) {
        return Scaffold(
          body: Stack(
            children: [
              const AnimatedBackground(),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 100.0),
                child: SingleChildScrollView(
                  controller: controller.scrollController,
                  child: Column(
                    children: [
                      const SizedBox(height: 100), // space for navbar
                      HeroSection(homeKey: controller.homeKey),
                      const SkillsSection(),
                      const ProjectsSection(),
                      const ExperienceSection(),
                      const ContactSection(),
                    ],
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TransparentNavBar(),
                ],
              ),
            ],
          ),

          // Scroll-to-top button
          floatingActionButton: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF6366F1).withOpacity(0.3),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: FloatingActionButton(
              onPressed: controller.scrollToTop,
              backgroundColor: Colors.transparent,
              elevation: 0,
              child: const Icon(Icons.keyboard_arrow_up, color: Colors.white),
            ),
          ),
        );
      },
    );
  }
}
