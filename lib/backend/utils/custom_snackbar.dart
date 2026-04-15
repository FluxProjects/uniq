import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../language/language_controller.dart';

class CustomSnackBar {
  static SnackbarController success(String message) {
    return Get.snackbar(
      'Success',
      Get.find<LanguageController>().getTranslation(message),
      backgroundColor: Colors.green,
      colorText: Colors.white,
      snackPosition: SnackPosition.TOP,
      duration: const Duration(seconds: 3),
      margin: const EdgeInsets.all(10),
      borderRadius: 10,
      icon: const Icon(Icons.check_circle, color: Colors.white),
    );
  }

  static SnackbarController error(String message) {
    return Get.snackbar(
      'Alert',
      Get.find<LanguageController>().getTranslation(message),
      backgroundColor: Colors.red,
      colorText: Colors.white,
      snackPosition: SnackPosition.TOP,
      duration: const Duration(seconds: 3),
      margin: const EdgeInsets.all(10),
      borderRadius: 10,
      icon: const Icon(Icons.error, color: Colors.white),
    );
  }

  static SnackbarController info(String message) {
    return Get.snackbar(
      'Information',
      Get.find<LanguageController>().getTranslation(message),
      backgroundColor: Colors.yellow,
      colorText: Colors.black,
      snackPosition: SnackPosition.TOP,
      duration: const Duration(seconds: 3),
      margin: const EdgeInsets.all(10),
      borderRadius: 10,
      icon: const Icon(Icons.info, color: Colors.black),
    );
  }
}
