import 'package:uniq/utils/basic_screen_imports.dart';

import '../../routes/routes.dart';

class WelcomeScreenController extends GetxController {
  void goToSignInScreen() {
    Get.toNamed(Routes.signInScreen);
  }

  void goToSignUpScreen() {
    Get.toNamed(Routes.signUpScreen);
  }
}
