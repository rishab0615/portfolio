/// Central registry for bundled asset paths.
abstract final class AppAssets {
  static const String animationCoding =
      'assets/animation/coding_animation.json';

  static const String iconFlutter = 'assets/icons/flutter_icon.png';
  static const String iconDart = 'assets/icons/dart_icon.png';
  static const String iconFirebase = 'assets/icons/firebase_icon.png';
  static const String iconUiUx = 'assets/icons/uiux_icon.png';
  static const String iconApi = 'assets/icons/api_icon.png';
  static const String cursor = 'assets/icons/cursor.png';

  /// Local project screenshots (synced from GitHub repos).
  static const String projectsDir = 'assets/projects/';
  static const String projectVelora = '${projectsDir}velora.png';
  static const String projectExpenseTracker = '${projectsDir}expense_piggy.png';
  static const String projectPoetistic = '${projectsDir}poetistic.png';
  static const String projectMoneyflow = '${projectsDir}moneyflow.png';
  static const String projectPortfolio = '${projectsDir}portfolio.png';
}
