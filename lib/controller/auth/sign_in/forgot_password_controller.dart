import 'dart:math';

import '/backend/services/auth/auth_api_services.dart';
import '../../../backend/local_storage/local_storage.dart';
import '../../../backend/model/auth/sign_in/forget_password_model.dart';
import '../../../backend/services/api_services.dart';
import '../../../routes/routes.dart';
import '../../../utils/basic_screen_imports.dart';

class ForgotPasswordController extends GetxController {
  final emailController = TextEditingController();

  void goToOTPVerificationScreen() {
    Get.toNamed(Routes.otpVerificationScreen);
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

  final _isLoading = false.obs;

  bool get isLoading => _isLoading.value;

  late ForgotPasswordEmailModel _forgotPasswordOtpModel;

  ForgotPasswordEmailModel get forgotPasswordOtpModel =>
      _forgotPasswordOtpModel;

  // --------------------------- Api function ----------------------------------
  // forgot password email process function
  Future<ForgotPasswordEmailModel> forgotPasswordProcess({
    required String email,
  }) async {
    _isLoading.value = true;

    update();

    Map<String, dynamic> inputBody = {'credentials': email};

    await AuthApiServices.forgotPasswordEmailApi(body: inputBody)
        .then((value) {
          _forgotPasswordOtpModel = value!;
          LocalStorage.saveToken(
            token: _forgotPasswordOtpModel.data.token.toString(),
          );
          Get.toNamed(Routes.otpVerificationScreen);
          update();
        })
        .catchError((onError) {
          log.e(onError);
        });

    _isLoading.value = false;
    update();
    return _forgotPasswordOtpModel;
  }
}
