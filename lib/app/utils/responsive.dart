import 'package:flutter/material.dart';

enum ScreenSize { mobile, tablet, desktop, ultrawide }

class Responsive {
  static const double mobileMax = 600;
  static const double tabletMax = 900;
  static const double desktopMax = 1400;

  static ScreenSize of(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width < mobileMax) return ScreenSize.mobile;
    if (width < tabletMax) return ScreenSize.tablet;
    if (width < desktopMax) return ScreenSize.desktop;
    return ScreenSize.ultrawide;
  }

  static bool isMobile(BuildContext context) =>
      of(context) == ScreenSize.mobile;

  static bool isTabletOrSmaller(BuildContext context) =>
      MediaQuery.sizeOf(context).width < tabletMax;

  static double horizontalPadding(BuildContext context) {
    return switch (of(context)) {
      ScreenSize.mobile => 16,
      ScreenSize.tablet => 32,
      ScreenSize.desktop => 48,
      ScreenSize.ultrawide => 80,
    };
  }

  static double sectionVerticalPadding(BuildContext context) {
    return switch (of(context)) {
      ScreenSize.mobile => 56,
      ScreenSize.tablet => 72,
      ScreenSize.desktop => 96,
      ScreenSize.ultrawide => 112,
    };
  }

  static double maxContentWidth(BuildContext context) {
    return switch (of(context)) {
      ScreenSize.mobile => double.infinity,
      ScreenSize.tablet => 720,
      ScreenSize.desktop => 1100,
      ScreenSize.ultrawide => 1280,
    };
  }

  static int projectColumns(BuildContext context) {
    return switch (of(context)) {
      ScreenSize.mobile => 1,
      ScreenSize.tablet => 2,
      ScreenSize.desktop => 2,
      ScreenSize.ultrawide => 3,
    };
  }

  static int skillColumns(BuildContext context) {
    return switch (of(context)) {
      ScreenSize.mobile => 2,
      ScreenSize.tablet => 3,
      ScreenSize.desktop => 5,
      ScreenSize.ultrawide => 5,
    };
  }

  static double skillCardAspectRatio(int columns) {
    return switch (columns) {
      2 => 0.92,
      3 => 1.0,
      5 => 0.88,
      _ => 1.05,
    };
  }

  static double scaledFont(
    BuildContext context, {
    required double mobile,
    required double tablet,
    required double desktop,
  }) {
    return switch (of(context)) {
      ScreenSize.mobile => mobile,
      ScreenSize.tablet => tablet,
      ScreenSize.desktop => desktop,
      ScreenSize.ultrawide => desktop * 1.05,
    };
  }
}

class ContentContainer extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;

  const ContentContainer({super.key, required this.child, this.padding});

  @override
  Widget build(BuildContext context) {
    final hPad = Responsive.horizontalPadding(context);
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: Responsive.maxContentWidth(context),
        ),
        child: Padding(
          padding: padding ?? EdgeInsets.symmetric(horizontal: hPad),
          child: child,
        ),
      ),
    );
  }
}
