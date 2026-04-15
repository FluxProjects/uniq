import '../../../backend/local_storage/local_storage.dart';
import '../../../backend/model/auth/sign_in/sign_in_model.dart';
import '../../../backend/services/api_services.dart';
import '../../../backend/services/auth/auth_api_services.dart';
import '../../../routes/routes.dart';
import '../../../utils/basic_screen_imports.dart';

class SignInController extends GetxController {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  RxBool isRemember = false.obs;

  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void goToForgotPasswordScreen() {
    Get.toNamed(Routes.forgotPasswordScreen);
  }

  void goToResetPasswordScreen() {
    Get.toNamed(Routes.resetPasswordScreen);
  }

  void goToSignUpScreen() {
    Get.toNamed(Routes.signUpScreen);
  }

  void goToNavigationScreen() {
    Get.toNamed(Routes.preHomeScreen);
  }

  void goToSignInScreen() {
    Get.toNamed(Routes.signInScreen);
  }

  /// >> set loading process & Sign In Model
  final _isLoading = false.obs;
  SignInModel? _signInModel;

  bool get isLoading => _isLoading.value;

  SignInModel? get signInModel => _signInModel;

  ///* Sign in process
  Future<SignInModel?> signInProcess() async {
    _isLoading.value = true;
    update();
    Map<String, dynamic> inputBody = {
      'email': usernameController.text,
      'password': passwordController.text,
    };

    await AuthApiServices.signInProcessApi(body: inputBody)
        .then((value) {
          if (value != null) {
            _signInModel = value;
            _saveDataLocalStorage();
          }
          _isLoading.value = false;
          update();
        })
        .catchError((onError) {
          debugPrint(onError.toString());
          _isLoading.value = false;
          update();
        });
    _isLoading.value = false;
    update();
    return _signInModel;
  }

  void _saveDataLocalStorage() {
    if (_signInModel == null) return;
    LocalStorage.saveIsSmsVerify(
      value: _signInModel!.data.user.smsVerified == 0 ? false : true,
    );

    LocalStorage.saveKyc(
      id: _signInModel!.data.user.kycVerified == 1 ? true : false,
    );

    if (_signInModel!.data.user.emailVerified == 1) {
      debugPrint("----------------VERIFIED");
      _goToSavedUser(_signInModel!);
    } else if (_signInModel!.data.user.emailVerified == 0) {
      debugPrint("----------------EMAIL NOT VERIFIED");
      LocalStorage.saveToken(token: _signInModel!.data.token);
      LocalStorage.saveId(id: _signInModel!.data.user.id);
      Get.toNamed(Routes.emailVerificationScreen);
    }
  }

  void _goToSavedUser(SignInModel signInModel) {
    LocalStorage.saveToken(token: signInModel.data.token);

    LocalStorage.isLoginSuccess(isLoggedIn: true);

    LocalStorage.saveEmail(email: signInModel.data.user.email);
    LocalStorage.saveId(id: signInModel.data.user.id);
    update();
    Get.offAllNamed(Routes.preHomeScreen);
  }
}
