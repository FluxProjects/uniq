import 'package:get/get.dart';

import '../controller/basic_settings/basic_settings_controller.dart';
import '../controller/profile/splash_screen_controller.dart';

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(SplashScreenController());
    Get.put(BasicSettingsController());
  }
}
