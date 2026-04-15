import 'dart:math';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../backend/local_storage/local_storage.dart';
import '../../routes/routes.dart';
import '../navigator_plug.dart';

class SplashScreenController extends GetxController
    with GetTickerProviderStateMixin {
  final navigatorPlug = NavigatorPlug();

  // Animation properties
  var logoOpacity = 0.0.obs;
  var logoScale = 0.1.obs; // Start very small
  var textOpacity = 0.0.obs;
  var lineWidth = 0.0.obs;
  var taglineOpacity = 0.0.obs;
  var glowIntensity = 0.0.obs;

  // Starfield properties
  late List<Map<String, double>> starPositions;
  late List<RxDouble> starOpacities;
  late List<double> starSizes;

  // Animation controllers
  late AnimationController sparkleController;
  late Animation<double> sparkleAnimation;

  @override
  void onInit() {
    super.onInit();
    _initializeStarfield();
    _initializeSparkleAnimation();
  }

  @override
  void onReady() {
    super.onReady();
    _startAnimations();

    navigatorPlug.startListening(
      seconds: 5, // Increased for better animation timing
      onChanged: () {
        LocalStorage.isLoggedIn()
            ? Get.offAndToNamed(Routes.preHomeScreen)
            : LocalStorage.isOnBoardDone()
            ? Get.offAndToNamed(Routes.signInScreen)
            : Get.offAllNamed(Routes.onboardScreen);
      },
    );
  }

  @override
  void onClose() {
    sparkleController.dispose();
    super.onClose();
  }

  void _initializeStarfield() {
    final random = Random();
    starPositions = List.generate(
      50,
      (index) => {'x': random.nextDouble(), 'y': random.nextDouble()},
    );
    starOpacities = List.generate(50, (index) => 0.0.obs);
    starSizes = List.generate(50, (index) => 1.0 + random.nextDouble() * 3.0);
  }

  void _initializeSparkleAnimation() {
    sparkleController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    sparkleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: sparkleController, curve: Curves.easeInOut),
    );

    sparkleAnimation.addListener(() {
      glowIntensity.value = sparkleAnimation.value;
    });
  }

  void _startAnimations() {
    // Start with logo fade in
    Future.delayed(const Duration(milliseconds: 300), () {
      logoOpacity.value = 1.0;
    });

    // Scale up from tiny to normal size with bounce
    Future.delayed(const Duration(milliseconds: 500), () {
      logoScale.value = 1.2; // Slightly oversized first
    });

    // Scale back to normal size
    Future.delayed(const Duration(milliseconds: 1200), () {
      logoScale.value = 1.0;
    });

    // Start sparkle/glow effect
    Future.delayed(const Duration(milliseconds: 1400), () {
      sparkleController.repeat(reverse: true);
    });

    // Fade in text elements
    Future.delayed(const Duration(milliseconds: 1800), () {
      textOpacity.value = 1.0;
    });

    Future.delayed(const Duration(milliseconds: 2200), () {
      lineWidth.value = 1.0;
      taglineOpacity.value = 1.0;
    });

    // Animate stars
    for (int i = 0; i < starOpacities.length; i++) {
      Future.delayed(Duration(milliseconds: 800 + (i * 25)), () {
        if (i < starOpacities.length) {
          starOpacities[i].value = 0.3 + Random().nextDouble() * 0.7;
        }
      });
    }
  }
}
