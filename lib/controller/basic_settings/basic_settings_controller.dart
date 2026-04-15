import 'dart:async';

import '../../backend/local_storage/local_storage.dart';
import '../../backend/model/basic_settings/basic_settings_model.dart';
import '../../backend/model/country/country_model.dart';
import '../../backend/services/api_endpoint.dart';
import '../../backend/services/api_services.dart';
import '../../backend/services/basic_settings/basic_settings_api_services.dart';
import '../../extensions/custom_extensions.dart';
import '../../model/onboard_model.dart';
import '../../utils/basic_screen_imports.dart';

class BasicSettingsController extends GetxController {
  RxString splashImage = ''.obs;
  RxString onboardImage = ''.obs;
  RxString onBoardTitle = ''.obs;
  RxString onBoardSubTitle = ''.obs;
  RxString appBasicLogo = ''.obs;
  RxString privacyPolicy = ''.obs;
  RxString contactUs = ''.obs;
  RxString aboutUs = ''.obs;
  List<Map<String, String>> jsonList = [];

  @override
  void onInit() {
    getBasicSettingsApiProcess();
    getCountryDataProcess();
    super.onInit();
  }

  final _isLoading = false.obs;

  bool get isLoading => _isLoading.value;
  BasicSettingsInfoModel? _appSettingsModel;

  BasicSettingsInfoModel get appSettingsModel => _appSettingsModel!;

  Future<BasicSettingsInfoModel?> getBasicSettingsApiProcess() async {
    _isLoading.value = true;
    update();
    try {
      final value = await BasicSettingsApiServices.getBasicSettingProcessApi();
      if (value != null) {
        _appSettingsModel = value;
        saveInfo();
      }
    } catch (onError) {
      debugPrint(onError.toString());
    } finally {
      _isLoading.value = false;
      update();
    }
    return _appSettingsModel;
  }

  final _isCountryLoading = false.obs;

  bool get isCountryLoading => _isCountryLoading.value;
  late CountryModel? _countryModel = null;

  CountryModel? get countryModel => _countryModel;

  Future<CountryModel?> getCountryDataProcess() async {
    _isCountryLoading.value = true;
    update();
    try {
      final value = await BasicSettingsApiServices.getCountryListApi();
      if (value != null) {
        _countryModel = value;
        List<Country> countries = _countryModel!.data.countries;
        jsonList = countries.map((Country country) {
          return {
            "name": country.name,
            "dial_code": country.mobileCode,
            "code": country.currencyCode,
          };
        }).toList();
        saveInfo();
      }
    } catch (onError) {
      debugPrint(onError.toString());
    } finally {
      _isCountryLoading.value = false;
      update();
    }
    return _countryModel;
  }

  void saveInfo() {
    if (_appSettingsModel == null) {
      debugPrint("🍓 _appSettingsModel is null, skipping saveInfo");
      return;
    }
    if (_appSettingsModel!.data.defaultCurrency.isNotEmpty) {
      LocalStorage.saveBaseCurrency(
        id: _appSettingsModel!.data.defaultCurrency.first.symbol,
      );
    }

    if (_appSettingsModel!.data.basicSettings.isNotEmpty) {
      appBasicLogo.value = _appSettingsModel!.data.basicImagePath.baseUrl
          .joinPath(_appSettingsModel!.data.basicImagePath.pathLocation)
          .joinPath(_appSettingsModel!.data.basicSettings.first.siteLogo);
      LocalStorage.saveLogoImage(logo: appBasicLogo.value);
    }

    /// >>> get splash & onboard data
    var onBoardImagePath = _appSettingsModel!.data.appImagePath.baseUrl
        .joinPath(_appSettingsModel!.data.appImagePath.pathLocation);
    var onBoardData = _appSettingsModel!.data.onboardScreen;
    onBoardModePages.clear();

    for (int i = 0; i < onBoardData.length; i++) {
      debugPrint("onBoardImagePath URL: $onBoardImagePath");

      onBoardModePages.add(
        OnboardModel(
          imagePath: onBoardImagePath.joinPath(onBoardData[i].image),
          title: onBoardData[i].title,
          subTitle: onBoardData[i].subTitle,
        ),
      );
    }

    if (_appSettingsModel!.data.splashScreen.isNotEmpty) {
      var imageSplash =
          _appSettingsModel!.data.splashScreen.first.splashScreenImage;
      splashImage.value = ApiEndpoint.mainDomain
          .joinPath(_appSettingsModel!.data.appImagePath.pathLocation)
          .joinPath(imageSplash);
      debugPrint("🍓🍓🍓🍓 ${splashImage.value}");
      LocalStorage.saveSplashImage(splash: splashImage.value);
    }

    if (_appSettingsModel!.data.basicSettings.isNotEmpty) {
      var data = _appSettingsModel!.data.basicSettings.first;
      _setInitialValue(data);
    }
  }

  void _setInitialValue(BasicSetting data) {
    Strings.appName = data.siteName;
    Strings.appVersion = _appSettingsModel!.data.splashScreen.first.version;
    CustomColor.primaryLightColor = HexColor(data.baseColor);
  }
}
