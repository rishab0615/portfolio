import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:portfolio/app/routes/app_pages.dart';
import 'app/theme/app_theme.dart';

main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Developer Portfolio',
      // ✅ Global MouseRegion wrapper
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      getPages: AppPages.pages,
    );
  }
}
