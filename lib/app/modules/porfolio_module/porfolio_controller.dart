import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PortfolioController extends GetxController {
  final ScrollController scrollController = ScrollController();
  final homeKey = GlobalKey();
  final aboutKey = GlobalKey();
  final projectsKey = GlobalKey();
  final experienceKey = GlobalKey();
  final contactKey = GlobalKey();

  final RxInt selectedSectionIndex = 0.obs;
  final RxDouble scrollProgress = 0.0.obs;
  final RxBool isNavScrolled = false.obs;
  final RxBool isMobileMenuOpen = false.obs;
  final RxBool isPageLoaded = false.obs;
  final Rx<Offset> pointer = Offset.zero.obs;

  final List<GlobalKey> sectionKeys = [];

  void setPointer(Offset value) => pointer.value = value;

  @override
  void onInit() {
    super.onInit();
    sectionKeys.addAll([homeKey, aboutKey, projectsKey, experienceKey, contactKey]);
    scrollController.addListener(_onScroll);
    Future.delayed(const Duration(milliseconds: 400), () {
      isPageLoaded.value = true;
    });
  }

  void _onScroll() {
    if (!scrollController.hasClients) return;

    final maxScroll = scrollController.position.maxScrollExtent;
    final currentScroll = scrollController.offset;
    scrollProgress.value =
        maxScroll > 0 ? (currentScroll / maxScroll).clamp(0.0, 1.0) : 0.0;
    isNavScrolled.value = currentScroll > 48;
    _updateActiveSection();
  }

  void _updateActiveSection() {
    int active = 0;

    for (var i = 0; i < sectionKeys.length; i++) {
      final ctx = sectionKeys[i].currentContext;
      if (ctx == null) continue;
      final box = ctx.findRenderObject() as RenderBox?;
      if (box == null) continue;
      final position = box.localToGlobal(Offset.zero).dy;
      if (position <= 120) active = i;
    }

    if (selectedSectionIndex.value != active) {
      selectedSectionIndex.value = active;
    }
  }

  void scrollToTop() {
    scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 800),
      curve: Curves.easeInOutCubic,
    );
    closeMobileMenu();
  }

  void scrollToSection(GlobalKey key, int index) {
    final ctx = key.currentContext;
    if (ctx == null) return;

    Scrollable.ensureVisible(
      ctx,
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeInOutCubic,
      alignment: 0.08,
    );
    selectedSectionIndex.value = index;
    closeMobileMenu();
  }

  void scrollToSectionByIndex(int index) {
    if (index < 0 || index >= sectionKeys.length) return;
    scrollToSection(sectionKeys[index], index);
  }

  void toggleMobileMenu() => isMobileMenuOpen.value = !isMobileMenuOpen.value;

  void closeMobileMenu() {
    if (isMobileMenuOpen.value) isMobileMenuOpen.value = false;
  }

  @override
  void onClose() {
    scrollController.removeListener(_onScroll);
    scrollController.dispose();
    super.onClose();
  }
}
