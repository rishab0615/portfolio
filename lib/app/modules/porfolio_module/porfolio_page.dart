import 'dart:ui';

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
        return MouseRegion(
          cursor: SystemMouseCursors.none,
          onHover: (eve) {
            controller.setPointer(eve.position);
          },
          child: Scaffold(
            body: Stack(
              children: [
                const AnimatedBackground(),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 100.0),
                  child: ScrollConfiguration(
                    behavior: ScrollConfiguration.of(context).copyWith(
                      scrollbars: false,
                      overscroll: false,
                    ),
                    child: SingleChildScrollView(
                      controller: controller.scrollController,
                      child: Column(
                        children: [
                          HeroSection(homeKey: controller.homeKey),
                          SkillsSection(sectionKey: controller.aboutKey),
                          ProjectsSection(sectionKey: controller.projectsKey),
                          ExperienceSection(sectionKey: controller.experienceKey),
                          ContactSection(sectionKey: controller.contactKey),
                        ],
                      ),
                    ),
                  ),
                ),
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [TransparentNavBar()],
                    ),
                  ),
                ),
                Obx(
                  () => Align(
                    alignment: Alignment.centerRight,
                    child: Container(
                      margin: const EdgeInsets.only(right: 40),
                      width: 20,
                      height: 300,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Align(
                        alignment: Alignment.topCenter,
                        child: FractionallySizedBox(
                          heightFactor: controller
                              .scrollProgress
                              .value, // proportional to scroll
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.blueAccent,
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 20,
                  right: 20,
                  child: AnimatedContainer(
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
                      child: const Icon(
                        Icons.keyboard_arrow_up,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                Obx(
                  () => AnimatedPositioned(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeOutExpo,
                    left: controller.pointer.value.dx,
                    top: controller.pointer.value.dy,
                    child: SizedBox(
                      height: 40,
                      width: 40,
                      child: Transform.rotate(
                        angle: -0.5,
                        child: ShaderMask(
                          shaderCallback: (bounds) => LinearGradient(
                            colors: [
                              Colors.deepPurpleAccent,
                              Colors.pinkAccent,
                              Colors.indigoAccent,
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ).createShader(bounds),
                          child: Icon(
                            Icons.navigation_rounded,
                            color: Colors.deepPurpleAccent,
                            size: 40,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            // Scroll-to-top button
          ),
        );
      },
    );
  }
}
