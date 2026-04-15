import 'dart:math' show max;

import '../../../backend/local_storage/local_storage.dart';
import '../../../backend/model/auth/sign_up/sign_up_model.dart';
import '../../../backend/services/auth/auth_api_services.dart';
import '../../../routes/routes.dart';
import '../../../utils/basic_screen_imports.dart';
import '../../../views/congratulation/congratulation_screen.dart';

class SignUpController extends GetxController {
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailAddressController = TextEditingController();
  final passwordController = TextEditingController();
  final signUpPhoneNoInputController = TextEditingController();
  final signUpcountryCodeController = TextEditingController();
  final countryController = TextEditingController(text: 'Qatar');
  RxString country = "Qatar".obs;

  RxString code = "+1".obs;

  void goToEmailVerificationScreen() {
    Get.toNamed(Routes.emailVerificationScreen);
  }

  void goToSignInScreen() {
    Get.toNamed(Routes.signInScreen);
  }

  final emailMaskRegExp = RegExp('^(.)(.*?)([^@]?)(?=@[^@]+\$)');

  String maskEmail(String input, [int minFill = 4, String fillChar = '*']) {
    return input.replaceFirstMapped(emailMaskRegExp, (m) {
      var start = m.group(1);
      var middle = fillChar * max(minFill, m.group(2)!.length);
      var end = m.groupCount >= 3 ? m.group(3) : start;
      return start! + middle + end!;
    });
  }

  /// >> set loading process & Sign Up Model
  final _isLoading = false.obs;
  late SignUpModel _signUpModel;

  /// >> get loading process & Sign Up Model
  bool get isLoading => _isLoading.value;

  SignUpModel get signUpModel => _signUpModel;

  ///* Sign Up Process Api
  Future<SignUpModel> signUpProcessApi() async {
    _isLoading.value = true;
    update();

    Map<String, dynamic> inputBody = {
      'first_name': firstNameController.text,
      'last_name': lastNameController.text,
      'email': emailAddressController.text,
      'password': passwordController.text.trim(),
      'country': countryController.text,
      'policy': 'on',
    };
    await AuthApiServices.signUpProcessApi(body: inputBody)
        .then((value) {
          if (value != null) {
            _signUpModel = value;
            _goToSavedUser(_signUpModel);
          }
          _isLoading.value = false;
          update();
        })
        .catchError((onError) {
          _isLoading.value = false;
          debugPrint(onError.toString());
        });

    return _signUpModel;
  }

  void _goToSavedUser(SignUpModel signUpModel) {
    LocalStorage.saveToken(token: signUpModel.data.token);
    LocalStorage.saveIsSmsVerify(
      value: signUpModel.data.user.smsVerified == 0 ? false : true,
    );

    if (signUpModel.data.user.emailVerified == 0) {
      Get.offNamed(Routes.emailVerificationScreen);
    } else {
      LocalStorage.isLoginSuccess(isLoggedIn: true);
      LocalStorage.saveId(id: signUpModel.data.user.id);
      Get.to(
        () => CongratulationScreen(
          title: Strings.congratulation,
          subTitle: Strings.signUpSuccess.tr,
          route: Routes.preHomeScreen,
        ),
      );
    }
  }
}
