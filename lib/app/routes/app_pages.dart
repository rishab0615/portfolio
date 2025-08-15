import '../../app/modules/porfolio_module/porfolio_bindings.dart';
import '../../app/modules/porfolio_module/porfolio_page.dart';
import 'package:get/get.dart';
part './app_routes.dart';
/**
 * GetX Generator - fb.com/htngu.99
 * */

abstract class AppPages {
  static final pages = [
    GetPage(
      name: Routes.PORFOLIO,
      page: () => PortfolioPage(),
      binding: porfolioBinding(),
    ),
  ];
}