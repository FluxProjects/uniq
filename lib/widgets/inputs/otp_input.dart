import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import '../../language/english.dart';
import '../../utils/custom_color.dart';
import '/language/language_controller.dart';

class OtpInputTextFieldWidget extends StatelessWidget {
  OtpInputTextFieldWidget({super.key, required this.controller});

  final TextEditingController controller;
  final RxString currentText = "".obs;

  void changeCurrentText(String value) {
    currentText.value = value;
  }

  @override
  Widget build(BuildContext context) {
    final double fieldWidth = math.min(
      48.0,
      (MediaQuery.sizeOf(context).width - 64) / 7,
    );
    return PinCodeTextField(
      cursorColor: CustomColor.whiteColor,
      controller: controller,
      appContext: context,
      length: 6,
      obscureText: false,
      validator: (v) {
        if (v!.length < 6) {
          return Get.find<LanguageController>().getTranslation(
            Strings.pleaseFillOutTheField,
          );
        } else {
          return null;
        }
      },
      keyboardType: TextInputType.number,
      keyboardAppearance: Brightness.dark,
      autoDismissKeyboard: true,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      textStyle: TextStyle(
        color: Get.isDarkMode
            ? CustomColor.primaryDarkTextColor
            : CustomColor.primaryLightTextColor,
      ),
      animationType: AnimationType.fade,
      enableActiveFill: true,
      enabled: true,
      pinTheme: PinTheme(
        shape: PinCodeFieldShape.circle,
        inactiveColor: CustomColor.whiteColor,
        activeColor: CustomColor.primaryLightColor,
        selectedColor: CustomColor.primaryLightColor,
        inactiveFillColor: CustomColor.primaryLightColor,
        activeFillColor: CustomColor.primaryLightColor,
        selectedFillColor: CustomColor.primaryLightColor,
        fieldHeight: math.min(50.0, fieldWidth + 2),
        fieldWidth: fieldWidth,
        borderWidth: 2,
        fieldOuterPadding: const EdgeInsets.all(1),
      ),
      onChanged: (String value) {
        changeCurrentText(value);
      },
    );
  }
}
