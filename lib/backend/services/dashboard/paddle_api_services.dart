import '../../model/paddle/check_paddle_schedule_model.dart';
import '../../model/paddle/paddle_checkout_model.dart';
import '../../model/paddle/paddle_list_model.dart';
import '../../model/paddle/paddle_schedule_service_model.dart';
import '../../model/paddle/search_paddle_model.dart';
import '../../model/paddle/paddle_services_data_model.dart';
import '../../utils/api_method.dart';
import '../../utils/custom_snackbar.dart';
import '../api_endpoint.dart';

class PaddleApiServices {
  ///* Get paddle list info process api
  static Future<PaddleListModel?> getPaddleListApi() async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(
        isBasic: false,
      ).get(ApiEndpoint.paddleListURL, showResult: true, code: 200);
      if (mapResponse != null) {
        PaddleListModel result = PaddleListModel.fromJson(mapResponse);

        return result;
      }
    } catch (e) {
      log.e('🐞🐞🐞 err from paddle list api service ==> $e 🐞🐞🐞');
      CustomSnackBar.error('Something went Wrong! in Paddle List Model');
      return null;
    }
    return null;
  }

  ///* Post paddle search process api
  static Future<SearchPaddleModel?> searchPaddleApi({
    required Map<String, dynamic> body,
  }) async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(
        isBasic: false,
      ).post(ApiEndpoint.searchPaddleURL, body, code: 200);
      if (mapResponse != null) {
        SearchPaddleModel result = SearchPaddleModel.fromJson(mapResponse);
        CustomSnackBar.success(result.message.success.first.toString());
        return result;
      }
    } catch (e) {
      log.e('err from search paddle process api service ==> $e');
      CustomSnackBar.error('Something went Wrong!');
      return null;
    }
    return null;
  }

  ///* Post check paddle schedule process api
  static Future<CheckPaddleScheduleModel?> checkPaddleScheduleApi({
    required Map<String, dynamic> body,
  }) async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(isBasic: false).post(
        ApiEndpoint.checkPaddleScheduleURL,
        body,
        code: 200,
        showResult: true,
      );
      if (mapResponse != null) {
        CheckPaddleScheduleModel result = CheckPaddleScheduleModel.fromJson(
          mapResponse,
        );
        CustomSnackBar.success(result.message.success.first.toString());
        return result;
      }
    } catch (e) {
      log.e('err from check paddle schedule process api service ==> $e');
      CustomSnackBar.error('Something went Wrong!');
      return null;
    }
    return null;
  }

  ///* Post paddle checkout process api
  static Future<PaddleCheckoutModel?> paddleCheckoutApi({
    required Map<String, dynamic> body,
  }) async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(
        isBasic: false,
      ).post(ApiEndpoint.paddleCheckoutURL, body, code: 200);
      if (mapResponse != null) {
        PaddleCheckoutModel result = PaddleCheckoutModel.fromJson(mapResponse);
        CustomSnackBar.success(result.message.success.first.toString());
        return result;
      }
    } catch (e) {
      log.e('err from paddle checkout process api service ==> $e');
      CustomSnackBar.error('Something went Wrong!');
      return null;
    }
    return null;
  }

  ///* Get paddle schedule and service process api
  static Future<PaddleScheduleServiceModel?> getPaddleService() async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(
        isBasic: false,
      ).get(ApiEndpoint.paddleServiceURL, code: 200);
      if (mapResponse != null) {
        PaddleScheduleServiceModel result = PaddleScheduleServiceModel.fromJson(
          mapResponse,
        );

        return result;
      }
    } catch (e) {
      log.e(
        '🐞🐞🐞 err from paddle schedule service api service ==> $e 🐞🐞🐞',
      );
      CustomSnackBar.error(
        'Something went Wrong! in Paddle Schedule Service Model',
      );
      return null;
    }
    return null;
  }

  ///* Get services data process api
  static Future<PaddleServicesDataModel?> getPaddleServicesDataApi() async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(
        isBasic: false,
      ).get(ApiEndpoint.paddleServicesURL, showResult: true, code: 200);
      if (mapResponse != null) {
        PaddleServicesDataModel result = PaddleServicesDataModel.fromJson(
          mapResponse,
        );

        return result;
      }
    } catch (e) {
      log.e('🐞🐞🐞 err from paddle services data api service ==> $e 🐞🐞🐞');
      CustomSnackBar.error(
        'Something went Wrong! in Paddle Services Data Model',
      );
      return null;
    }
    return null;
  }

  ///* Get paddle details process api
  static Future<dynamic> getPaddleDetailsApi(String slug) async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(
        isBasic: false,
      ).get("${ApiEndpoint.paddleDetailsURL}/$slug", code: 200);
      if (mapResponse != null) {
        return mapResponse;
      }
    } catch (e) {
      log.e('🐞🐞🐞 err from paddle details api service ==> $e 🐞🐞🐞');
      CustomSnackBar.error('Something went Wrong! in Paddle Details API');
      return null;
    }
    return null;
  }

  ///* Get paddle list by category process api
  static Future<PaddleListModel?> getPaddleListByCategoryApi(
    String categoryId,
  ) async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(isBasic: false).get(
        "${ApiEndpoint.paddleListByCategoryURL}?category_id=$categoryId",
        showResult: true,
        code: 200,
      );
      if (mapResponse != null) {
        PaddleListModel result = PaddleListModel.fromJson(mapResponse);
        return result;
      }
    } catch (e) {
      log.e(
        '🐞🐞🐞 err from paddle list by category api service ==> $e 🐞🐞🐞',
      );
      CustomSnackBar.error('Something went Wrong! in Paddle List Category API');
      return null;
    }
    return null;
  }
}

