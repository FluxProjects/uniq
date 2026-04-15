import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../backend/utils/custom_snackbar.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../routes/routes.dart';

class AIBeautyController extends GetxController {
  final List<BeautyToolModel> beautyTools = [
    BeautyToolModel(
      id: 'skincare',
      title: 'Skincare Routine',
      description: 'Personalised regimen',
      icon: Icons.eco,
      color: const Color(0xFF4CAF50),
    ),
    BeautyToolModel(
      id: 'analyzer',
      title: 'Skin Analyzer',
      description: 'AI skin analysis',
      icon: Icons.search,
      color: const Color(0xFF2196F3),
    ),
    BeautyToolModel(
      id: 'style',
      title: 'Style Recommender',
      description: 'Style suggestions',
      icon: Icons.style,
      color: const Color(0xFF795548),
    ),
    BeautyToolModel(
      id: 'ingredients',
      title: 'Ingredient Checker',
      description: 'Check product ingredients',
      icon: FontAwesomeIcons.flask,
      color: const Color(0xFFFFC107),
    ),
    BeautyToolModel(
      id: 'coach',
      title: 'Beauty Coach',
      description: 'Virtual beauty coach',
      icon: Icons.smart_toy,
      color: const Color(0xFF9C27B0),
    ),
    BeautyToolModel(
      id: 'climate',
      title: 'Climate-Shield Advisor',
      description: 'Weather-adaptive beauty advice',
      icon: Icons.wb_sunny,
      color: const Color(0xFFFF5722),
    ),
    BeautyToolModel(
      id: 'pollution',
      title: 'Pollution-Guard Advisor',
      description: 'Anti-pollution routines',
      icon: Icons.air,
      color: const Color(0xFF03A9F4),
    ),
    BeautyToolModel(
      id: 'nailart',
      title: 'Nail Art Generator',
      description: 'AI nail designs',
      icon: FontAwesomeIcons.handSparkles,
      color: const Color(0xFF607D8B),
    ),
    BeautyToolModel(
      id: 'makeup',
      title: 'Makeup Look Generator',
      description: 'AI makeup looks',
      icon: Icons.face_retouching_natural,
      color: const Color(0xFF8BC34A),
    ),
  ];

  void handleToolPress(String id) {
    switch (id) {
      case 'skincare':
        Get.toNamed(Routes.skincareRoutineScreen);
        break;
      case 'analyzer':
        Get.toNamed(Routes.skinAnalyzerScreen);
        break;
      case 'style':
        Get.toNamed(Routes.styleRecommenderScreen);
        break;
      case 'ingredients':
        Get.toNamed(Routes.ingredientCheckerScreen);
        break;
      case 'climate':
        Get.toNamed(Routes.climateShieldAdvisorScreen);
        break;
      case 'pollution':
        Get.toNamed(Routes.pollutionGuardAdvisorScreen);
        break;
      case 'makeup':
        Get.toNamed(Routes.makeupLookGeneratorScreen);
        break;
      case 'coach':
        Get.toNamed(Routes.beautyCoachScreen);
        break;
      case 'nailart':
        Get.toNamed(Routes.nailArtGeneratorScreen);
        break;
      default:
        CustomSnackBar.info('The $id feature is under development.');
        break;
    }
  }
}

class BeautyToolModel {
  final String id;
  final String title;
  final String description;
  final IconData icon;
  final Color color;

  BeautyToolModel({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
  });
}
