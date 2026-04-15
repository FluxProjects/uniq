import '../../../backend/model/common/common_success_model.dart';
import '../../../backend/services/auth/auth_api_services.dart';
import '../../../routes/routes.dart';
import '../../../utils/basic_screen_imports.dart';

class ChangePasswordScreenController extends GetxController {
  final oldPasswordController = TextEditingController();
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  void goToNavigationScreen() {
    Get.toNamed(Routes.bottomNavigationBar);
  }

  final _isLoading = false.obs;

  bool get isLoading => _isLoading.value;

  late CommonSuccessModel _commonSuccessModel;

  CommonSuccessModel get commonSuccessModel => _commonSuccessModel;

  // --------------------------- Api function ----------------------------------
  // reset password process function
  Future<CommonSuccessModel> changePasswordProcess() async {
    _isLoading.value = true;
    update();

    Map<String, dynamic> inputBody = {
      'current_password': oldPasswordController.text,
      'password': newPasswordController.text,
      'password_confirmation': confirmPasswordController.text,
    };

    await AuthApiServices.changePasswordApi(body: inputBody)
        .then((value) {
          _commonSuccessModel = value!;
          oldPasswordController.clear();
          newPasswordController.clear();
          confirmPasswordController.clear();

          update();
        })
        .catchError((onError) {
          debugPrint(onError);
        });

    _isLoading.value = false;
    update();
    return _commonSuccessModel;
  }
}
