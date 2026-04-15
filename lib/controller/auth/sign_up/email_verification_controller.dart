import 'dart:async';

import 'package:uniq/utils/basic_screen_imports.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import '../../../backend/local_storage/local_storage.dart';
import '../../../backend/model/common/common_success_model.dart';
import '../../../backend/services/api_services.dart';
import '../../../backend/services/auth/auth_api_services.dart';
import '../../../routes/routes.dart';

class EmailVerificationController extends GetxController {
  final codeController = TextEditingController();
  StreamController<ErrorAnimationType>? errorController;

  RxString currentText = "".obs;

  void changeCurrentText(String value) {
    currentText.value = value;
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

  void resendCode() {
    resendOtpProcess();
    timer?.cancel();
    secondsRemaining.value = 59;
    minuteRemaining.value = 01;
    enableResend.value = false;
    timerInit();
  }

  void goToBottomNavigationBar() {
    Get.toNamed(Routes.preHomeScreen);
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
    _isLoading.value = true;
    update();

    Map<String, dynamic> inputBody = {'code': code};

    await AuthApiServices.emailOtpVerifyApi(body: inputBody)
        .then((value) {
          _commonSuccessModel = value!;
          LocalStorage.saveSuccess(
            success: _commonSuccessModel.message.success.first.toString(),
          );
          goToCongratulationScreen();
          update();
        })
        .catchError((onError) {
          debugPrint(onError);
        });

    _isLoading.value = false;
    update();
    return _commonSuccessModel;
  }

  final _resendLoading = false.obs;
  bool get resendLoading => _resendLoading.value;

  Future<CommonSuccessModel> resendOtpProcess() async {
    _resendLoading.value = true;
    codeController.clear();
    update();

    await AuthApiServices.emailResendProcessApi()
        .then((value) {
          _commonSuccessModel = value!;

          _resendLoading.value = false;
          update();
        })
        .catchError((onError) {
          log.e(onError);
        });

    _resendLoading.value = false;
    update();
    return _commonSuccessModel;
  }

  void goToCongratulationScreen() {
    Get.toNamed(Routes.preHomeScreen);
  }
}
