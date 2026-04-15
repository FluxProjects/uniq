import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import '../../utils/custom_color.dart';

class CodeInputTextFieldWidget extends StatelessWidget {
  const CodeInputTextFieldWidget({super.key, required this.controller});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return PinCodeTextField(
      cursorColor: CustomColor.blackColor,
      controller: controller,
      appContext: context,
      length: 6,
      obscureText: false,
      keyboardType: TextInputType.number,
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
        inactiveColor: CustomColor.gradientBlackColor.withValues(alpha: 0.05),
        activeColor: CustomColor.primaryLightColor.withValues(alpha: 0.02),
        selectedColor: CustomColor.primaryLightColor,
        inactiveFillColor: CustomColor.gradientBlackColor.withValues(
          alpha: 0.2,
        ),
        activeFillColor: CustomColor.primaryLightColor,
        selectedFillColor: CustomColor.primaryLightColor,
        fieldHeight: 50,
        fieldWidth: 48,
        borderWidth: 2,
        fieldOuterPadding: const EdgeInsets.all(1),
      ),
      onChanged: (String value) {},
    );
  }
}
