import '../../../routes/routes.dart';
import '../../../utils/basic_screen_imports.dart';

class CustomDrawerController extends GetxController {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final messageController = TextEditingController();

  void goToSignInScreen() {
    Get.toNamed(Routes.signInScreen);
  }
}
