import '/backend/local_storage/local_storage.dart';
import '../../model/auth/sign_in/forget_password_model.dart';
import '../../model/auth/sign_in/sign_in_model.dart';
import '../../model/auth/sign_up/sign_up_model.dart';
import '../../model/common/common_success_model.dart';
import '../../utils/api_method.dart';
import '../../utils/custom_snackbar.dart';
import '../api_endpoint.dart';

class AuthApiServices {
  ///* Sign in api services
  static Future<SignInModel?> signInProcessApi({
    required Map<String, dynamic> body,
  }) async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(
        isBasic: true,
      ).post(ApiEndpoint.loginURL, body, code: 200, showResult: true);
      if (mapResponse != null) {
        SignInModel result = SignInModel.fromJson(mapResponse);
        CustomSnackBar.success(result.message.success.first.toString());
        return result;
      }
    } catch (e) {
      log.e('🐞🐞🐞 err from Sign in api service ==> $e 🐞🐞🐞');
      CustomSnackBar.error('Something went Wrong! in SignInModel');
      return null;
    }
    return null;
  }

  ///*Forget password

  //Forgot Password Otp Api method
  static Future<ForgotPasswordEmailModel?> forgotPasswordEmailApi({
    required Map<String, dynamic> body,
  }) async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(isBasic: true).post(
        ApiEndpoint.userForgotPasswordSendOtpURL,
        body,
        code: 200,
        showResult: true,
      );
      if (mapResponse != null) {
        ForgotPasswordEmailModel forgotPasswordOtpModel =
            ForgotPasswordEmailModel.fromJson(mapResponse);
        CustomSnackBar.success(
          forgotPasswordOtpModel.message.success.first.toString(),
        );
        return forgotPasswordOtpModel;
      }
    } catch (e) {
      log.e('🐞🐞🐞 err from forgot password email api service ==> $e 🐞🐞🐞');
      CustomSnackBar.error('Something went Wrong!');
      return null;
    }
    return null;
  }

  //sign up email verification Api method
  static Future<CommonSuccessModel?> emailVerificationApi({
    required Map<String, dynamic> body,
  }) async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(isBasic: false).post(
        "${ApiEndpoint.userRegisterOtpVerifyURL}${LocalStorage.getToken()}",
        body,
        code: 200,
        showResult: true,
      );
      if (mapResponse != null) {
        CommonSuccessModel commonSuccessModel = CommonSuccessModel.fromJson(
          mapResponse,
        );

        return commonSuccessModel;
      }
    } catch (e) {
      log.e('🐞🐞🐞 err from email verification api service ==> $e 🐞🐞🐞');
      CustomSnackBar.error('Something went Wrong!');
      return null;
    }
    return null;
  }

  ///* Reset password process api
  static Future<CommonSuccessModel?> resetPasswordApi({
    required Map<String, dynamic> body,
  }) async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(
        isBasic: true,
      ).post(ApiEndpoint.resetPasswordURL, body, code: 200);
      if (mapResponse != null) {
        CommonSuccessModel result = CommonSuccessModel.fromJson(mapResponse);

        return result;
      }
    } catch (e) {
      log.e('🐞🐞🐞 err from Reset password process api service ==> $e 🐞🐞🐞');
      CustomSnackBar.error(
        'Something went Wrong! in Reset password process api',
      );
      return null;
    }
    return null;
  }

  ///* Change password process api
  static Future<CommonSuccessModel?> changePasswordApi({
    required Map<String, dynamic> body,
  }) async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(
        isBasic: false,
      ).post(ApiEndpoint.passwordUpdateURL, body, code: 200);
      if (mapResponse != null) {
        CommonSuccessModel result = CommonSuccessModel.fromJson(mapResponse);
        CustomSnackBar.success(result.message.success.first.toString());

        return result;
      }
    } catch (e) {
      log.e(
        '🐞🐞🐞 err from Change password process api service ==> $e 🐞🐞🐞',
      );
      CustomSnackBar.error(
        'Something went Wrong! in Change password process api',
      );
      return null;
    }
    return null;
  }

  ///______________________________  SIGN UP API PROCESS _____________________________

  ///* Sign up process api
  static Future<SignUpModel?> signUpProcessApi({
    required Map<String, dynamic> body,
  }) async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(
        isBasic: true,
      ).post(ApiEndpoint.registerURL, body, code: 200);
      if (mapResponse != null) {
        SignUpModel result = SignUpModel.fromJson(mapResponse);
        return result;
      }
    } catch (e) {
      log.e('🐞🐞🐞 err from Sign up api service ==> $e 🐞🐞🐞');
      CustomSnackBar.error('Something went Wrong! in SignUpModel');
      return null;
    }
    return null;
  }

  ///* Email otp verify process api
  static Future<CommonSuccessModel?> emailOtpVerifyApi({
    required Map<String, dynamic> body,
  }) async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(
        isBasic: false,
      ).post(ApiEndpoint.registerOtpVerifyURL, body, code: 200);
      if (mapResponse != null) {
        CommonSuccessModel result = CommonSuccessModel.fromJson(mapResponse);

        return result;
      }
    } catch (e) {
      log.e(
        '🐞🐞🐞 err from Email otp verify process api service ==> $e 🐞🐞🐞',
      );
      CustomSnackBar.error(
        'Something went Wrong! in Email otp verify process api',
      );
      return null;
    }
    return null;
  }

  ///* Email resend otp process api
  static Future<CommonSuccessModel?> emailResendProcessApi() async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(
        isBasic: false,
      ).get(ApiEndpoint.registerOtpResendURL, code: 200);
      if (mapResponse != null) {
        CommonSuccessModel result = CommonSuccessModel.fromJson(mapResponse);
        return result;
      }
    } catch (e) {
      log.e(
        '🐞🐞🐞 err from  Email resend otp process api service ==> $e 🐞🐞🐞',
      );
      CustomSnackBar.error(
        'Something went Wrong! in Email resend otp process api',
      );
      return null;
    }
    return null;
  }

  ///* forget resend otp process api
  static Future<CommonSuccessModel?> forgetPasswordResendOtpProcessApi() async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(isBasic: false).get(
        "${ApiEndpoint.forgetPasswordOtpResendURL}${LocalStorage.getToken()}",
        code: 200,
      );
      if (mapResponse != null) {
        CommonSuccessModel result = CommonSuccessModel.fromJson(mapResponse);
        return result;
      }
    } catch (e) {
      log.e(
        '🐞🐞🐞 err from  Email resend otp process api service ==> $e 🐞🐞🐞',
      );
      CustomSnackBar.error(
        'Something went Wrong! in Email resend otp process api',
      );
      return null;
    }
    return null;
  }

  ///  Sign out process api
  static Future<CommonSuccessModel?> signOutProcessApi() async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(
        isBasic: false,
      ).post(ApiEndpoint.logOutURL, {}, code: 200);
      if (mapResponse != null) {
        CommonSuccessModel result = CommonSuccessModel.fromJson(mapResponse);

        return result;
      }
    } catch (e) {
      log.e('err from Sign out process api service ==> $e');
      CustomSnackBar.error('Something went Wrong!');
      return null;
    }
    return null;
  }
}
