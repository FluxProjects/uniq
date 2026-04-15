import '../../model/clinic/check_clinic_schedule_model.dart';
import '../../model/clinic/clinic_checkout_model.dart';
import '../../model/clinic/clinic_list_model.dart';
import '../../model/clinic/clinic_schedule_service_model.dart';
import '../../model/clinic/search_clinic_model.dart';
import '../../model/clinic/clinic_services_data_model.dart';
import '../../utils/api_method.dart';
import '../../utils/custom_snackbar.dart';
import '../api_endpoint.dart';

class ClinicApiServices {
  ///* Get clinic list info process api
  static Future<ClinicListModel?> getClinicListApi() async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(
        isBasic: false,
      ).get(ApiEndpoint.clinicListURL, showResult: true, code: 200);
      if (mapResponse != null) {
        ClinicListModel result = ClinicListModel.fromJson(mapResponse);

        return result;
      }
    } catch (e) {
      log.e('🐞🐞🐞 err from clinic list api service ==> $e 🐞🐞🐞');
      CustomSnackBar.error('Something went Wrong! in Clinic List Model');
      return null;
    }
    return null;
  }

  ///* Post clinic search process api
  static Future<SearchClinicModel?> searchClinicApi({
    required Map<String, dynamic> body,
  }) async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(
        isBasic: false,
      ).post(ApiEndpoint.searchClinicURL, body, code: 200);
      if (mapResponse != null) {
        SearchClinicModel result = SearchClinicModel.fromJson(mapResponse);
        CustomSnackBar.success(result.message.success.first.toString());
        return result;
      }
    } catch (e) {
      log.e('err from search clinic process api service ==> $e');
      CustomSnackBar.error('Something went Wrong!');
      return null;
    }
    return null;
  }

  ///* Post check clinic schedule process api
  static Future<CheckClinicScheduleModel?> checkClinicScheduleApi({
    required Map<String, dynamic> body,
  }) async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(isBasic: false).post(
        ApiEndpoint.checkClinicScheduleURL,
        body,
        code: 200,
        showResult: true,
      );
      if (mapResponse != null) {
        CheckClinicScheduleModel result = CheckClinicScheduleModel.fromJson(
          mapResponse,
        );
        CustomSnackBar.success(result.message.success.first.toString());
        return result;
      }
    } catch (e) {
      log.e('err from check clinic schedule process api service ==> $e');
      CustomSnackBar.error('Something went Wrong!');
      return null;
    }
    return null;
  }

  ///* Post clinic checkout process api
  static Future<ClinicCheckoutModel?> clinicCheckoutApi({
    required Map<String, dynamic> body,
  }) async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(
        isBasic: false,
      ).post(ApiEndpoint.clinicCheckoutURL, body, code: 200);
      if (mapResponse != null) {
        ClinicCheckoutModel result = ClinicCheckoutModel.fromJson(mapResponse);
        CustomSnackBar.success(result.message.success.first.toString());
        return result;
      }
    } catch (e) {
      log.e('err from clinic checkout process api service ==> $e');
      CustomSnackBar.error('Something went Wrong!');
      return null;
    }
    return null;
  }

  ///* Get clinic schedule and service process api
  static Future<ClinicScheduleServiceModel?> getClinicService() async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(
        isBasic: false,
      ).get(ApiEndpoint.clinicServiceURL, code: 200);
      if (mapResponse != null) {
        ClinicScheduleServiceModel result = ClinicScheduleServiceModel.fromJson(
          mapResponse,
        );

        return result;
      }
    } catch (e) {
      log.e(
        '🐞🐞🐞 err from clinic schedule service api service ==> $e 🐞🐞🐞',
      );
      CustomSnackBar.error(
        'Something went Wrong! in Clinic Schedule Service Model',
      );
      return null;
    }
    return null;
  }

  ///* Get services data process api
  static Future<ClinicServicesDataModel?> getClinicServicesDataApi() async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(
        isBasic: false,
      ).get(ApiEndpoint.clinicServicesURL, showResult: true, code: 200);
      if (mapResponse != null) {
        ClinicServicesDataModel result = ClinicServicesDataModel.fromJson(
          mapResponse,
        );

        return result;
      }
    } catch (e) {
      log.e('🐞🐞🐞 err from clinic services data api service ==> $e 🐞🐞🐞');
      CustomSnackBar.error(
        'Something went Wrong! in Clinic Services Data Model',
      );
      return null;
    }
    return null;
  }

  ///* Get clinic details process api
  static Future<dynamic> getClinicDetailsApi(String slug) async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(
        isBasic: false,
      ).get("${ApiEndpoint.clinicDetailsURL}/$slug", code: 200);
      if (mapResponse != null) {
        return mapResponse;
      }
    } catch (e) {
      log.e('🐞🐞🐞 err from clinic details api service ==> $e 🐞🐞🐞');
      CustomSnackBar.error('Something went Wrong! in Clinic Details API');
      return null;
    }
    return null;
  }

  ///* Get clinic list by category process api
  static Future<ClinicListModel?> getClinicListByCategoryApi(
    String categoryId,
  ) async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(isBasic: false).get(
        "${ApiEndpoint.clinicListByCategoryURL}?category_id=$categoryId",
        showResult: true,
        code: 200,
      );
      if (mapResponse != null) {
        ClinicListModel result = ClinicListModel.fromJson(mapResponse);
        return result;
      }
    } catch (e) {
      log.e(
        '🐞🐞🐞 err from clinic list by category api service ==> $e 🐞🐞🐞',
      );
      CustomSnackBar.error('Something went Wrong! in Clinic List Category API');
      return null;
    }
    return null;
  }
}
