import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import '/backend/services/auth/auth_api_services.dart';
import '../../../backend/local_storage/local_storage.dart';
import '../../../backend/model/common/common_success_model.dart';
import '../../../routes/routes.dart';

class OtpVerificationController extends GetxController {
  final pinCodeController = TextEditingController();
  StreamController<ErrorAnimationType>? errorController;

  RxString currentText = "".obs;

  void changeCurrentText(String value) {
    currentText.value = value;
  }

  void resendCode() {
    resendOtpProcess();
    timer?.cancel();
    secondsRemaining.value = 59;
    enableResend.value = false;
    minuteRemaining.value = 01;
    timerInit();
  }

  @override
  void onInit() {
    errorController = StreamController<ErrorAnimationType>();
    timerInit();
    super.onInit();
  }

  void timerInit() {
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (minuteRemaining.value != 0) {
        secondsRemaining.value--;
        if (secondsRemaining.value == 0) {
          secondsRemaining.value = 59;
          minuteRemaining.value = 0;
        }
      } else if (minuteRemaining.value == 0 && secondsRemaining.value != 0) {
        secondsRemaining.value--;
      } else {
        enableResend.value = true;
      }
    });
  }

  RxInt secondsRemaining = 59.obs;
  RxInt minuteRemaining = 01.obs;
  RxBool enableResend = false.obs;
  Timer? timer;

  void goToResetPasswordScreen() {
    Get.toNamed(Routes.resetPasswordScreen);
  }

  // api loading process indicator variable
  final _isLoading = false.obs;

  bool get isLoading => _isLoading.value;

  late CommonSuccessModel _commonSuccessModel;

  CommonSuccessModel get commonSuccessModel => _commonSuccessModel;

  // --------------------------- Api function ----------------------------------
  // email verification process function
  Future<CommonSuccessModel> emailVerificationProcess({
    required String code,
  }) async {
    Map<String, dynamic> inputBody = {
      'code': code,
      "token": LocalStorage.getToken(),
    };
    _isLoading.value = true;
    update();
    await AuthApiServices.emailVerificationApi(body: inputBody)
        .then((value) {
          _commonSuccessModel = value!;

          LocalStorage.saveSuccess(
            success: _commonSuccessModel.message.success.first.toString(),
          );
          goToCongratulationScreen();
          update();
        })
        .catchError((onError) {
          _isLoading.value = false;
          debugPrint(onError);
        });

    _isLoading.value = false;
    update();
    return _commonSuccessModel;
  }

  void goToCongratulationScreen() {
    Get.toNamed(Routes.resetPasswordScreen);
  }

  final _resendLoading = false.obs;
  bool get resendLoading => _resendLoading.value;

  Future<CommonSuccessModel> resendOtpProcess() async {
    _resendLoading.value = true;
    pinCodeController.clear();
    update();

    await AuthApiServices.forgetPasswordResendOtpProcessApi()
        .then((value) {
          _commonSuccessModel = value!;

          _resendLoading.value = false;
          update();
        })
        .catchError((onError) {
          debugPrint(onError);
        });

    _resendLoading.value = false;
    update();
    return _commonSuccessModel;
  }
}
