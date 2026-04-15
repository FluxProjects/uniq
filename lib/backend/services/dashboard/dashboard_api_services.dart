import '../../model/check_schedule_model.dart';
import '../../model/home/parlour_checkout_model.dart';
import '../../model/home/parlour_list_model.dart';
import '../../model/home/schedule_service_model.dart';
import '../../model/home/search_parlour_model.dart';
import '../../model/home/services_data_model.dart';
import '../../utils/api_method.dart';
import '../../utils/custom_snackbar.dart';
import '../api_endpoint.dart';

class DashboardApiServices {
  ///* Get parlour list info process api
  static Future<ParlourListModel?> getParlourListApi() async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(
        isBasic: false,
      ).get(ApiEndpoint.parlourListURL, showResult: true, code: 200);
      if (mapResponse != null) {
        ParlourListModel result = ParlourListModel.fromJson(mapResponse);

        return result;
      }
    } catch (e) {
      log.e('🐞🐞🐞 err from  parlour list api service ==> $e 🐞🐞🐞');
      CustomSnackBar.error('Something went Wrong! in Parlour List Model');
      return null;
    }
    return null;
  }

  ///* Post parlour search process api

  static Future<SearchParlourModel?> searchParlourApi({
    required Map<String, dynamic> body,
  }) async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(
        isBasic: false,
      ).post(ApiEndpoint.searchParlourURL, body, code: 200);
      if (mapResponse != null) {
        SearchParlourModel result = SearchParlourModel.fromJson(mapResponse);
        CustomSnackBar.success(result.message.success.first.toString());
        return result;
      }
    } catch (e) {
      log.e('err from search parlour process api service ==> $e');
      CustomSnackBar.error('Something went Wrong!');
      return null;
    }
    return null;
  }

  ///* Post check schedule process api

  static Future<CheckScheduleModel?> checkScheduleApi({
    required Map<String, dynamic> body,
  }) async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(
        isBasic: false,
      ).post(ApiEndpoint.checkScheduleURL, body, code: 200, showResult: true);
      if (mapResponse != null) {
        CheckScheduleModel result = CheckScheduleModel.fromJson(mapResponse);
        CustomSnackBar.success(result.message.success.first.toString());
        return result;
      }
    } catch (e) {
      log.e('err from check schedule process api service ==> $e');
      CustomSnackBar.error('Something went Wrong!');
      return null;
    }
    return null;
  }

  ///* Post parlour checkout process api

  static Future<CheckoutModel?> parlourCheckoutApi({
    required Map<String, dynamic> body,
  }) async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(
        isBasic: false,
      ).post(ApiEndpoint.parlourCheckoutURL, body, code: 200);
      if (mapResponse != null) {
        CheckoutModel result = CheckoutModel.fromJson(mapResponse);
        CustomSnackBar.success(result.message.success.first.toString());
        return result;
      }
    } catch (e) {
      log.e('err from  parlour checkout process api service ==> $e');
      CustomSnackBar.error('Something went Wrong!');
      return null;
    }
    return null;
  }

  ///* Get parlour list info process api
  static Future<ScheduleAndServiceModel?> getParlourService() async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(
        isBasic: false,
      ).get(ApiEndpoint.parlourServiceURL, code: 200);
      if (mapResponse != null) {
        ScheduleAndServiceModel result = ScheduleAndServiceModel.fromJson(
          mapResponse,
        );

        return result;
      }
    } catch (e) {
      log.e('🐞🐞🐞 err from  parlour list api service ==> $e 🐞🐞🐞');
      CustomSnackBar.error('Something went Wrong! in Parlour List Model');
      return null;
    }
    return null;
  }

  ///* Get services data process api
  static Future<ServicesDataModel?> getServicesDataApi() async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(
        isBasic: false,
      ).get(ApiEndpoint.servicesURL, showResult: true, code: 200);
      if (mapResponse != null) {
        ServicesDataModel result = ServicesDataModel.fromJson(mapResponse);

        return result;
      }
    } catch (e) {
      log.e('🐞🐞🐞 err from services data api service ==> $e 🐞🐞🐞');
      CustomSnackBar.error('Something went Wrong! in Services Data Model');
      return null;
    }
    return null;
  }

  ///* Get parlour details process api
  static Future<dynamic> getParlourDetailsApi(String slug) async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(
        isBasic: false,
      ).get("${ApiEndpoint.parlourDetailsURL}/$slug", code: 200);
      if (mapResponse != null) {
        // Returning raw map since no specific model exists yet
        return mapResponse;
      }
    } catch (e) {
      log.e('🐞🐞🐞 err from parlour details api service ==> $e 🐞🐞🐞');
      CustomSnackBar.error('Something went Wrong! in Parlour Details API');
      return null;
    }
    return null;
  }

  ///* Get parlour list by category process api
  static Future<ParlourListModel?> getParlourListByCategoryApi(
    String categoryId,
  ) async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(isBasic: false).get(
        "${ApiEndpoint.parlourListByCategoryURL}?category_id=$categoryId",
        showResult: true,
        code: 200,
      );
      if (mapResponse != null) {
        ParlourListModel result = ParlourListModel.fromJson(mapResponse);
        return result;
      }
    } catch (e) {
      log.e(
        '🐞🐞🐞 err from parlour list by category api service ==> $e 🐞🐞🐞',
      );
      CustomSnackBar.error(
        'Something went Wrong! in Parlour List Category API',
      );
      return null;
    }
    return null;
  }
}
