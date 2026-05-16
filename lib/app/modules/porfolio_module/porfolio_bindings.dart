import 'package:portfolio/app/modules/porfolio_module/porfolio_controller.dart';
import 'package:get/get.dart';
/**
 * GetX Template Generator - fb.com/htngu.99
 * */

class porfolioBinding implements Bindings {
  @override
  void dependencies() {
    Get.put(PortfolioController(), permanent: true);
  }
}