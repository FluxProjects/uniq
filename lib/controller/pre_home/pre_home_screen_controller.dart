import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../routes/routes.dart';

class PreHomeScreenController extends GetxController {
  var selectedCardIndex = (-1).obs;
  var selectedCategory = "SALON".obs;

  void updateCategory(String category) {
    selectedCategory.value = category;
  }

  void navigateToCard(String route) {
    debugPrint('Navigating to route: $route'); // DEBUG
    if (route == Routes.bottomNavigationBar) {
      Get.offAllNamed(Routes.bottomNavigationBar);
    } else {
      debugPrint('Calling Get.toNamed($route)'); // DEBUG
      Get.toNamed(route);
    }
  }

  void navigateToHome() {
    Get.offAllNamed(Routes.bottomNavigationBar);
  }

  void setSelectedCard(int index) {
    selectedCardIndex.value = index;
  }

  void clearSelection() {
    selectedCardIndex.value = -1;
  }
}
