// ignore: depend_on_referenced_packages
import 'package:http/http.dart' as http;

import '../model/auth/login_model.dart';
import '../model/common/common_success_model.dart';
import '../utils/api_method.dart';
import '../utils/custom_snackbar.dart';
import '../utils/logger.dart';
import 'api_endpoint.dart';

final log = logger(ApiServices);

class ApiServices {
  static var client = http.Client();

  //Login Api method
  static Future<LoginModel?> loginApi({
    required Map<String, dynamic> body,
  }) async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(isBasic: true).post(
        ApiEndpoint.loginURL,
        body,
        code: 200,
        duration: 15,
        showResult: true,
      );
      if (mapResponse != null) {
        LoginModel loginModel = LoginModel.fromJson(mapResponse);
        CustomSnackBar.success(loginModel.message.success.first.toString());
        return loginModel;
      }
    } catch (e) {
      log.e('🐞🐞🐞 err from login api service ==> $e 🐞🐞🐞');
      CustomSnackBar.error('Something went Wrong! in LoginModel');
      return null;
    }
    return null;
  }

  //
  // //Register Api method
  //   static Future<RegisterModel?> registerApi(
  //       {required Map<String, dynamic> body}) async {
  //     Map<String, dynamic>? mapResponse;
  //     try {
  //       mapResponse = await ApiMethod(isBasic: true)
  //           .post('${ApiConfig.baseUrl}/user/register', body, code: 200);
  //       if (mapResponse != null) {
  //         RegisterModel registerModel = RegisterModel.fromJson(mapResponse);
  //         ToastMessage.success(registerModel.message.success.first.toString());
  //         return registerModel;
  //       }
  //     } catch (e) {
  //       debugPrint('err from register api service ==> $e');
  //       ToastMessage.error('Something went Wrong!');
  //       return null;
  //     }
  //     return null;
  //   }

  // delete account
  static Future<CommonSuccessModel?> deleteAccountApi({
    required Map<String, dynamic> body,
  }) async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(
        isBasic: false,
      ).post(ApiEndpoint.deleteAccountURL, body, code: 200);
      if (mapResponse != null) {
        CommonSuccessModel checkUserModel = CommonSuccessModel.fromJson(
          mapResponse,
        );
        CustomSnackBar.success(checkUserModel.message.success.first.toString());
        return checkUserModel;
      }
    } catch (e) {
      log.e('🐞🐞🐞 err from delete account service ==> $e 🐞🐞🐞');
      CustomSnackBar.error('Something went Wrong! in delete account ');
      return null;
    }
    return null;
  }
}
