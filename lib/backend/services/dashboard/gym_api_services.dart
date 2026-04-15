import '../../model/gym/check_gym_schedule_model.dart';
import '../../model/gym/gym_checkout_model.dart';
import '../../model/gym/gym_list_model.dart';
import '../../model/gym/gym_schedule_service_model.dart';
import '../../model/gym/search_gym_model.dart';
import '../../model/gym/gym_services_data_model.dart';
import '../../utils/api_method.dart';
import '../../utils/custom_snackbar.dart';
import '../api_endpoint.dart';

class GymApiServices {
  ///* Get gym list info process api
  static Future<GymListModel?> getGymListApi() async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(
        isBasic: false,
      ).get(ApiEndpoint.gymListURL, showResult: true, code: 200);
      if (mapResponse != null) {
        GymListModel result = GymListModel.fromJson(mapResponse);

        return result;
      }
    } catch (e) {
      log.e('🐞🐞🐞 err from gym list api service ==> $e 🐞🐞🐞');
      CustomSnackBar.error('Something went Wrong! in Gym List Model');
      return null;
    }
    return null;
  }

  ///* Post gym search process api
  static Future<SearchGymModel?> searchGymApi({
    required Map<String, dynamic> body,
  }) async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(
        isBasic: false,
      ).post(ApiEndpoint.searchGymURL, body, code: 200);
      if (mapResponse != null) {
        SearchGymModel result = SearchGymModel.fromJson(mapResponse);
        CustomSnackBar.success(result.message.success.first.toString());
        return result;
      }
    } catch (e) {
      log.e('err from search gym process api service ==> $e');
      CustomSnackBar.error('Something went Wrong!');
      return null;
    }
    return null;
  }

  ///* Post check gym schedule process api
  static Future<CheckGymScheduleModel?> checkGymScheduleApi({
    required Map<String, dynamic> body,
  }) async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(isBasic: false).post(
        ApiEndpoint.checkGymScheduleURL,
        body,
        code: 200,
        showResult: true,
      );
      if (mapResponse != null) {
        CheckGymScheduleModel result = CheckGymScheduleModel.fromJson(
          mapResponse,
        );
        CustomSnackBar.success(result.message.success.first.toString());
        return result;
      }
    } catch (e) {
      log.e('err from check gym schedule process api service ==> $e');
      CustomSnackBar.error('Something went Wrong!');
      return null;
    }
    return null;
  }

  ///* Post gym checkout process api
  static Future<GymCheckoutModel?> gymCheckoutApi({
    required Map<String, dynamic> body,
  }) async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(
        isBasic: false,
      ).post(ApiEndpoint.gymCheckoutURL, body, code: 200);
      if (mapResponse != null) {
        GymCheckoutModel result = GymCheckoutModel.fromJson(mapResponse);
        CustomSnackBar.success(result.message.success.first.toString());
        return result;
      }
    } catch (e) {
      log.e('err from gym checkout process api service ==> $e');
      CustomSnackBar.error('Something went Wrong!');
      return null;
    }
    return null;
  }

  ///* Get gym schedule and service process api
  static Future<GymScheduleServiceModel?> getGymService() async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(
        isBasic: false,
      ).get(ApiEndpoint.gymServiceURL, code: 200);
      if (mapResponse != null) {
        GymScheduleServiceModel result = GymScheduleServiceModel.fromJson(
          mapResponse,
        );

        return result;
      }
    } catch (e) {
      log.e(
        '🐞🐞🐞 err from gym schedule service api service ==> $e 🐞🐞🐞',
      );
      CustomSnackBar.error(
        'Something went Wrong! in Gym Schedule Service Model',
      );
      return null;
    }
    return null;
  }

  ///* Get services data process api
  static Future<GymServicesDataModel?> getGymServicesDataApi() async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(
        isBasic: false,
      ).get(ApiEndpoint.gymServicesURL, showResult: true, code: 200);
      if (mapResponse != null) {
        GymServicesDataModel result = GymServicesDataModel.fromJson(
          mapResponse,
        );

        return result;
      }
    } catch (e) {
      log.e('🐞🐞🐞 err from gym services data api service ==> $e 🐞🐞🐞');
      CustomSnackBar.error(
        'Something went Wrong! in Gym Services Data Model',
      );
      return null;
    }
    return null;
  }

  ///* Get gym details process api
  static Future<dynamic> getGymDetailsApi(String slug) async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(
        isBasic: false,
      ).get("${ApiEndpoint.gymDetailsURL}/$slug", code: 200);
      if (mapResponse != null) {
        return mapResponse;
      }
    } catch (e) {
      log.e('🐞🐞🐞 err from gym details api service ==> $e 🐞🐞🐞');
      CustomSnackBar.error('Something went Wrong! in Gym Details API');
      return null;
    }
    return null;
  }

  ///* Get gym list by category process api
  static Future<GymListModel?> getGymListByCategoryApi(
    String categoryId,
  ) async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(isBasic: false).get(
        "${ApiEndpoint.gymListByCategoryURL}?category_id=$categoryId",
        showResult: true,
        code: 200,
      );
      if (mapResponse != null) {
        GymListModel result = GymListModel.fromJson(mapResponse);
        return result;
      }
    } catch (e) {
      log.e(
        '🐞🐞🐞 err from gym list by category api service ==> $e 🐞🐞🐞',
      );
      CustomSnackBar.error('Something went Wrong! in Gym List Category API');
      return null;
    }
    return null;
  }
}

