import 'package:flutter/material.dart';

import '../theme/app_assets.dart';

class SkillItem {
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final String? assetPath;

  const SkillItem({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    this.assetPath,
  });
}

class ProjectItem {
  final bool iswide;
  final String title;
  final String description;
  final List<String> technologies;
  final List<Color> gradientColors;
  final IconData mockupIcon;
  final String? imageAsset;
  final String? githubUrl;
  final String? liveUrl;

  const ProjectItem({
    required this.title,
    required this.description,
    required this.technologies,
    required this.gradientColors,
    required this.mockupIcon,
    this.imageAsset,
    this.githubUrl,
    this.iswide=false,
    this.liveUrl,
  });

  LinearGradient get gradient => LinearGradient(
        colors: gradientColors,
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );
}

class ExperienceItem {
  final String title;
  final String company;
  final String period;
  final String description;
  final List<String> achievements;

  const ExperienceItem({
    required this.title,
    required this.company,
    required this.period,
    required this.description,
    required this.achievements,
  });
}

class NavItem {
  final String label;
  final IconData icon;
  final int sectionIndex;

  const NavItem({
    required this.label,
    required this.icon,
    required this.sectionIndex,
  });
}

abstract final class PortfolioData {
  static const String name = 'Rishab Sharma';
  static const String title = 'Software Developer';
  static const String email = 'rehnirishab@gmail.com';
  static const String phone = '+91 8360969808';
  static const String location = 'SAS Nagar (Mohali), Punjab, India';
  static const String githubUrl = 'https://github.com/rishab0615';
  static const String linkedInUrl =
      'https://www.linkedin.com/in/rishab-sharma-3ba404235/';
  static const String cvUrl = '';
  static const String yearsExperience = '1.6+ years';

  static const String bio =
      'Software developer specializing in Flutter, Dart, and Firebase — '
      'building cross-platform apps with GetX, Provider, and Bloc. Experienced '
      'in API integration, payment gateways, real-time chat/calls, and CI/CD.';

  static const List<String> roles = [
    'Flutter Developer',
    'Software Developer',
    'Firebase & API Specialist',
    'GetX · Provider · Bloc',
  ];

  static const List<NavItem> navItems = [
    NavItem(label: 'Home', icon: Icons.home_outlined, sectionIndex: 0),
    NavItem(label: 'Skills', icon: Icons.auto_awesome_outlined, sectionIndex: 1),
    NavItem(label: 'Projects', icon: Icons.work_outline, sectionIndex: 2),
    NavItem(label: 'Experience', icon: Icons.timeline_outlined, sectionIndex: 3),
    NavItem(label: 'Contact', icon: Icons.mail_outline, sectionIndex: 4),
  ];

  static const List<SkillItem> skills = [
    SkillItem(
      title: 'Flutter',
      description: 'Cross-platform UI for mobile, web & desktop apps',
      icon: Icons.flutter_dash,
      color: Color(0xFF54C5F8),
      assetPath: AppAssets.iconFlutter,
    ),
    SkillItem(
      title: 'Dart',
      description: 'Clean architecture, async patterns & type-safe code',
      icon: Icons.code,
      color: Color(0xFF0175C2),
      assetPath: AppAssets.iconDart,
    ),
    SkillItem(
      title: 'State Management',
      description: 'GetX, Provider, Bloc — scalable app architecture',
      icon: Icons.account_tree_outlined,
      color: Color(0xFF8B5CF6),
    ),
    SkillItem(
      title: 'Clean Architecture',
      description: 'MVVM, MVP & layered, testable project structure',
      icon: Icons.layers_outlined,
      color: Color(0xFF6366F1),
    ),
    SkillItem(
      title: 'Firebase',
      description: 'Auth, Firestore, real-time data & cloud integration',
      icon: Icons.cloud_outlined,
      color: Color(0xFFFFCA28),
      assetPath: AppAssets.iconFirebase,
    ),
    SkillItem(
      title: 'API Integration',
      description: 'REST APIs, SDKs, chat/calls & third-party services',
      icon: Icons.api_outlined,
      color: Color(0xFF06B6D4),
      assetPath: AppAssets.iconApi,
    ),
    SkillItem(
      title: 'Payments',
      description: 'Payment gateway integration & secure checkout flows',
      icon: Icons.payment_outlined,
      color: Color(0xFF059669),
    ),
    SkillItem(
      title: 'JavaScript',
      description: 'Node.js backends & full-stack collaboration',
      icon: Icons.code,
      color: Color(0xFFF7DF1E),
    ),
    SkillItem(
      title: 'UI/UX',
      description: 'Pixel-perfect interfaces with smooth animations',
      icon: Icons.palette_outlined,
      color: Color(0xFFEC4899),
      assetPath: AppAssets.iconUiUx,
    ),
    SkillItem(
      title: 'Git & CI/CD',
      description: 'Version control, pipelines, JIRA & agile workflows',
      icon: Icons.integration_instructions_outlined,
      color: Color(0xFFF97316),
    ),
  ];

  static const List<ProjectItem> projects = [
    ProjectItem(
      title: 'Velora E-Commerce',
      description:
          'Full-featured Flutter e-commerce app with Firebase auth, cart & checkout, product browsing, wishlist, and order management.',
      technologies: ['Flutter', 'Firebase', 'GetX'],
      gradientColors: [Color(0xFF059669), Color(0xFF10B981)],
      mockupIcon: Icons.shopping_bag_outlined,
      imageAsset: AppAssets.projectVelora,
      githubUrl:
          'https://github.com/rishab0615/velora-ecommerce-app-flutter',
    ),
    ProjectItem(
      title: 'Poetistic',
      description:
          'Modern poetry app with Riverpod state management, smooth animations, and a premium reading experience.',
      technologies: ['Flutter', 'Riverpod', 'Animations'],
      gradientColors: [Color(0xFF8B5CF6), Color(0xFFEC4899)],
      mockupIcon: Icons.auto_stories_outlined,
      imageAsset: AppAssets.projectPoetistic,
      githubUrl: 'https://github.com/rishab0615/poetistic_app',
      liveUrl:
          'https://drive.google.com/file/d/1sMwLh6wrS8Gt9oCy3zPLHz1Mw0w9cCgb/view?usp=sharing',
    ),
    ProjectItem(
      title: 'MoneyFlow',
      description:
          'A modern finance tracking app UI built with Flutter — clean dashboards for managing income and expenses.',
      technologies: ['Flutter', 'UI/UX', 'Charts'],
      gradientColors: [Color(0xFF3B82F6), Color(0xFF1D4ED8)],
      mockupIcon: Icons.account_balance_wallet_outlined,
      imageAsset: AppAssets.projectMoneyflow,
      githubUrl: 'https://github.com/rishab0615/moneyflow-ui-flutter',
    ),
    ProjectItem(
      title: 'Expense Tracker',
      description:
          'Personal finance app to track expenses, manage budgets, and set saving goals with an intuitive interface.',
      technologies: ['Flutter', 'Dart', 'Local Storage'],
      gradientColors: [Color(0xFF6366F1), Color(0xFF06B6D4)],
      mockupIcon: Icons.savings_outlined,
      imageAsset: AppAssets.projectExpenseTracker,
      githubUrl: 'https://github.com/rishab0615/Expense-tracker',
    ),
    ProjectItem(
      iswide: true,
      title: 'Developer Portfolio',
      description:
          'This responsive Flutter web portfolio with glassmorphism UI, scroll-driven navigation, and subtle motion design.',
      technologies: ['Flutter', 'GetX', 'Lottie', 'Web'],
      gradientColors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
      mockupIcon: Icons.web,
      imageAsset: AppAssets.projectPortfolio,
      githubUrl: 'https://github.com/rishab0615/portfolio',
    ),
  ];

  static const List<ExperienceItem> experiences = [
    ExperienceItem(
      title: 'Software Developer',
      company: 'Freelancer',
      period: 'Nov 2025 — Present',
      description:
          'Delivering Flutter apps and client solutions — from UI prototypes to production-ready builds with Firebase and API integrations.',
      achievements: [
        'Building and shipping cross-platform Flutter applications',
        'End-to-end development: UI, state management, APIs & deployment',
        'Active open-source portfolio on GitHub',
      ],
    ),
    ExperienceItem(
      title: 'Software Developer',
      company: 'NS Ventures',
      period: 'Dec 2024 — Nov 2025',
      description:
          'Developed B2B mobile solutions at an IT consulting firm focused on technology-driven products, sales, and marketing platforms.',
      achievements: [
        'Built scalable Flutter apps with GetX and Firebase',
        'Integrated REST APIs, payment flows & real-time features',
        'Collaborated in agile environment with Git & CI/CD practices',
      ],
    ),
    ExperienceItem(
      title: 'Software Developer - Intern',
      company: 'Excellence Technology',
      period: 'Jun 2024 — Dec 2024',
      description:
          'Software development role in Mohali — strengthened Flutter fundamentals, architecture patterns (MVVM/MVP), and production workflows.',
      achievements: [
        'Developed Flutter applications with clean architecture',
        'Practiced Provider, Bloc & GetX state management patterns',
        'Gained hands-on experience with API integration & Git workflows',
      ],
    ),
  ];
}
