import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';

import '../../../utils/basic_screen_imports.dart';

class NetworkController extends GetxController {
  late List<ConnectivityResult> connectivityResults;
  late StreamSubscription<List<ConnectivityResult>> _streamSubscription;
  final Connectivity _connectivity = Connectivity();

  @override
  void onInit() async {
    super.onInit();
    _initConnectivity();
    _streamSubscription = _connectivity.onConnectivityChanged.listen(
      _updateConnectionStatus,
    );
  }

  Future<void> _initConnectivity() async {
    connectivityResults = await _connectivity.checkConnectivity();
    _updateConnectionStatus(connectivityResults); // Optional: check immediately
  }

  void _updateConnectionStatus(List<ConnectivityResult> results) {
    if (kDebugMode) print("STATUS : $results");

    final connectivityResult = results.isNotEmpty
        ? results.first
        : ConnectivityResult.none;

    if (connectivityResult == ConnectivityResult.none) {
      Get.dialog(
        barrierDismissible: false,
        barrierColor: Get.isDarkMode
            ? CustomColor.primaryBGDarkColor
            : CustomColor.primaryBGLightColor,
        PopScope(
          onPopInvokedWithResult: (value, pop) => false,
          child: Center(
            child: Column(
              mainAxisAlignment: mainCenter,
              children: [
                verticalSpace(Dimensions.heightSize * 1),
                const TitleHeading3Widget(
                  color: CustomColor.primaryBGDarkColor,
                  text: "Please Check Your Internet",
                ),
                verticalSpace(Dimensions.heightSize * 1),
                TitleHeading4Widget(
                  padding: EdgeInsets.symmetric(
                    horizontal: Dimensions.paddingSize,
                  ),
                  color: CustomColor.primaryLightColor,
                  textAlign: TextAlign.center,
                  text:
                      "App will work automatically when internet is available!",
                ),
                verticalSpace(Dimensions.heightSize * 10),
              ],
            ),
          ),
        ),
      );
    } else {
      if (Get.isDialogOpen ?? false) {
        Get.back();
      }
    }
  }

  @override
  void onClose() {
    _streamSubscription.cancel();
  }
}
