import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'language_model.dart';
import 'language_service.dart';

class AppTranslations extends Translations {
  final Map<String, Map<String, String>> _keys;
  AppTranslations(this._keys);

  @override
  Map<String, Map<String, String>> get keys => _keys;
}

class LanguageController extends GetxController {
  RxString selectedLanguage = "".obs; // Selected language is English
  RxString defLangKey = "".obs; // Default language is English

  @override
  void onInit() {
    fetchLanguages()
        .then((value) => getDefaultKey())
        .then((value) => languageDirection);
    super.onInit();
  }

  List<Language> languages = [];
  var isLoadingValue = true.obs;

  bool get isLoading => isLoadingValue.value;
  static const String selectedLanguageKey = 'selectedLanguage';

  Future<void> fetchLanguages() async {
    isLoadingValue.value = true;
    try {
      final languageService = LanguageService();
      languages = await languageService.fetchLanguages();
      _registerTranslations();
      isLoadingValue.value = false;
    } catch (e) {
      debugPrint('Error fetching language data: $e');
      isLoadingValue.value = false;
    }
  }

  void _registerTranslations() {
    final Map<String, Map<String, String>> translationMap = {};
    for (final lang in languages) {
      translationMap[lang.code] = lang.translateKeyValues;
    }
    Get.clearTranslations();
    Get.addTranslations(translationMap);
    final locale = Locale(selectedLanguage.value.isNotEmpty ? selectedLanguage.value : (defLangKey.value.isNotEmpty ? defLangKey.value : 'en'));
    Get.updateLocale(locale);
  }

  // >> get default language key
  String getDefaultKey() {
    isLoadingValue.value = true;
    if (languages.isEmpty) {
      isLoadingValue.value = false;
      return "en";
    }
    final selectedLang = languages.firstWhere(
      (lang) => lang.status == true,
      orElse: () => languages.firstWhere(
        (lang) => lang.status == false,
        orElse: () => languages.first,
      ), // Fallback to language default code, when status true.
    );
    defLangKey.value = selectedLang.code;

    // Load selected language from cache
    final box = GetStorage();
    selectedLanguage.value = box.read(selectedLanguageKey) ?? defLangKey.value;

    isLoadingValue.value = false;
    return selectedLang.code;
  }

  void changeLanguage(String newLanguage) {
    selectedLanguage.value = newLanguage;
    final box = GetStorage();
    box.write(selectedLanguageKey, newLanguage);
    Get.updateLocale(Locale(newLanguage));
  }

  String getTranslation(String key) {
    if (key == 'appLHelpSupport') {
      return 'Help & Support';
    } else if (key == 'appLAppName') {
      return 'UniQ';
    } else if (key == 'appLNewToUniQ') {
      return 'New to UniQ?';
    } else if (key == 'appLDeleteAccount') {
      return 'Delete Account';
    } else if (key == 'appLDeleteAccountSubTitle') {
      return 'Do you want to delete your account?';
    } else if (key == 'appLCash') {
      return 'Cash Payment';
    } else if (key == 'appLCancel') {
      return 'Cancel';
    } else if (key == 'appLOkay') {
      return 'Okay';
    } else if (key == 'appLLifestyle') {
      return 'Lifestyle';
    }

    if (languages.isEmpty) {
      return key;
    }

    final selectedLang = languages.firstWhere(
      (lang) => lang.code == selectedLanguage.value,
      orElse: () => languages.firstWhere(
        (lang) => lang.code == defLangKey.value,
        orElse: () => languages.first,
      ),
    );

    final defaultLanguage = languages.firstWhere(
      (lang) => lang.code == 'en',
      orElse: () => languages.first,
    );

    String value;
    if (selectedLang.translateKeyValues[key] == '' ||
        selectedLang.translateKeyValues[key] == null) {
      value = defaultLanguage.translateKeyValues[key] ?? key;
    } else {
      value = selectedLang.translateKeyValues[key] ?? key;
    }

    return value;
  }

  /// Get text direction [ when selected language null return default direction ]
  TextDirection get languageDirection {
    if (languages.isEmpty) return TextDirection.ltr;
    try {
      final selectedLang = languages.firstWhere(
        (lang) => lang.code == selectedLanguage.value,
        orElse: () => languages.firstWhere(
          (lang) => lang.code == defLangKey.value,
          orElse: () => languages.first,
        ),
      );
      return selectedLang.dir == 'rtl' ? TextDirection.rtl : TextDirection.ltr;
    } catch (e) {
      return TextDirection.ltr;
    }
  }
}
