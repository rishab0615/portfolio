import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PortfolioController extends GetxController {
  final ScrollController scrollController = ScrollController();
  final homeKey = GlobalKey();
  final aboutKey = GlobalKey();
  final projectsKey = GlobalKey();
  final experienceKey = GlobalKey();
  final contactKey = GlobalKey();

  final RxBool isHomeHovered = false.obs;
  final RxBool isAboutHovered = false.obs;
  final RxBool isProjectsHovered = false.obs;
  final RxBool isContactHovered = false.obs;

  final RxInt selectedSectionIndex = 0.obs; // 0 for Home, 1 for About, 2 for Projects, 3 for Contact

  final RxDouble scrollProgress = 0.0.obs;

  void setSelectedSection(int index) => selectedSectionIndex.value = index;

  final Rx<Offset> pointer = Offset(0, 0).obs;
  void setPointer(Offset value) => pointer.value = value;
  void setHomeHovered(bool value) => isHomeHovered.value = value;
  void setAboutHovered(bool value) => isAboutHovered.value = value;
  void setProjectsHovered(bool value) => isProjectsHovered.value = value;
  void setContactHovered(bool value) => isContactHovered.value = value;

  void scrollToTop() {
    scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 800),
      curve: Curves.easeInOut,
    );
  }

  void scrollToSection(GlobalKey key, int index) {
    Scrollable.ensureVisible(
      key.currentContext!,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOut,
    );
    setSelectedSection(index);
  }

  @override
  void onInit() {
    super.onInit();
    scrollController.addListener(_updateScrollProgress);
  }

  void _updateScrollProgress() {
    if (!scrollController.hasClients) return;

    final maxScroll = scrollController.position.maxScrollExtent;
    final currentScroll = scrollController.offset;
    scrollProgress.value = (currentScroll / maxScroll).clamp(0.0, 1.0);
  }

  @override
  void onClose() {
    scrollController.dispose();
    super.onClose();
  }
}
