import '../../model/basic_settings/basic_settings_model.dart';
import '../../model/country/country_model.dart';
import '../../utils/api_method.dart';
import '../../utils/custom_snackbar.dart';
import '../api_endpoint.dart';

class BasicSettingsApiServices {
  ///* Basic settings get api process
  static Future<BasicSettingsInfoModel?> getBasicSettingProcessApi() async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(
        isBasic: true,
      ).get(ApiEndpoint.basicSettingsURL, code: 200, showResult: true);
      if (mapResponse != null) {
        BasicSettingsInfoModel result = BasicSettingsInfoModel.fromJson(
          mapResponse,
        );
        log.e('🐞🐞🐞 response ==> $mapResponse 🐞🐞🐞');
        return result;
      }
    } catch (e) {
      log.e(
        '🐞🐞🐞 err from Basic settings get process api service ==> $e 🐞🐞🐞',
      );
      CustomSnackBar.error('Something went Wrong! in BasicSettingsInfoModel');
      return null;
    }
    return null;
  }

  ///* country get api process
  static Future<CountryModel?> getCountryListApi() async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(
        isBasic: true,
      ).get(ApiEndpoint.countryListURL, code: 200, showResult: true);
      if (mapResponse != null) {
        CountryModel result = CountryModel.fromJson(mapResponse);

        return result;
      }
    } catch (e) {
      log.e('🐞🐞🐞 err from country get process api service ==> $e 🐞🐞🐞');
      CustomSnackBar.error('Something went Wrong! in CountryModel');
      return null;
    }
    return null;
  }
}
