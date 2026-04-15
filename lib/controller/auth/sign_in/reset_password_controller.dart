import 'package:uniq/backend/services/auth/auth_api_services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../backend/local_storage/local_storage.dart';
import '../../../backend/model/common/common_success_model.dart';
import '../../../language/english.dart';
import '../../../routes/routes.dart';
import '../../../views/congratulation/congratulation_screen.dart';

class ResetPasswordController extends GetxController {
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  void gotoResetPasswordController() {}
  // api loading process indicator variable
  final _isLoading = false.obs;

  bool get isLoading => _isLoading.value;

  late CommonSuccessModel _commonSuccessModel;

  CommonSuccessModel get commonSuccessModel => _commonSuccessModel;

  // --------------------------- Api function ----------------------------------
  // reset password process function
  Future<CommonSuccessModel> resetPasswordPrecess({
    required String password,
    required String passwordConfirmation,
  }) async {
    _isLoading.value = true;
    update();

    Map<String, dynamic> inputBody = {
      'password': password,
      'password_confirmation': passwordConfirmation,
      'token': LocalStorage.getToken(),
    };

    await AuthApiServices.resetPasswordApi(body: inputBody)
        .then((value) {
          _commonSuccessModel = value!;
          LocalStorage.saveSuccess(
            success: _commonSuccessModel.message.success.first.toString(),
          );

          Get.to(
            () => CongratulationScreen(
              title: Strings.congratulation,
              subTitle: Strings.resetPasswordSuccess.tr,
              route: Routes.signInScreen,
            ),
          );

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
