import 'package:flutter/services.dart';

import '../../language/language_controller.dart';
import '../../utils/basic_widget_imports.dart';

class TextInputWidget extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final String? labelText;
  final TextInputType? keyboardType;
  final bool? readOnly;
  final Color? color;
  final double focusedBorderWidth;
  final double enabledBorderWidth;
  final Color? borderColor;
  final Widget? suffixIcon;
  final VoidCallback? onTap;

  final List<TextInputFormatter>? inputFormatters;

  TextInputWidget({
    super.key,
    required this.controller,
    required this.hintText,
    this.keyboardType,
    this.readOnly = false,
    this.focusedBorderWidth = 2,
    this.enabledBorderWidth = 2,
    this.color = Colors.transparent,
    this.borderColor = CustomColor.blackColor,
    this.suffixIcon,
    this.onTap,
    this.inputFormatters,
    this.labelText,
  });
  final languageController = Get.put(LanguageController());
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TitleHeading4Widget(
          text: hintText,
          fontWeight: FontWeight.w500,
          color: CustomColor.blackColor,
        ),
        verticalSpace(Dimensions.marginBetweenInputTitleAndBox),
        SizedBox(
          height: Dimensions.inputBoxHeight,
          width: double.infinity,
          child: TextFormField(
            style: Get.isDarkMode
                ? CustomStyle.darkHeading4TextStyle.copyWith(
                    color: CustomColor.primaryDarkColor,
                    fontSize: Dimensions.headingTextSize2 * .8,
                  )
                : CustomStyle.lightHeading4TextStyle.copyWith(
                    color: CustomColor.primaryLightColor,
                    fontSize: Dimensions.headingTextSize2 * .8,
                  ),

            readOnly: readOnly!,
            inputFormatters: inputFormatters,
            controller: controller,
            keyboardType: keyboardType,
            validator: (String? value) {
              if (value!.isEmpty) {
                return Get.find<LanguageController>().isLoading
                    ? ""
                    : Get.find<LanguageController>().getTranslation(
                        Strings.pleaseFillOutTheField,
                      );
              } else {
                return null;
              }
            },
            decoration: InputDecoration(
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: borderColor!.withValues(alpha: .15),
                  width: focusedBorderWidth,
                ),
              ),

              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: borderColor!.withValues(alpha: .15),
                  width: focusedBorderWidth,
                ),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(Dimensions.radius * 0.7),
                borderSide: const BorderSide(color: Colors.red, width: 1),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(Dimensions.radius * 0.7),
                borderSide: const BorderSide(color: Colors.red, width: 1),
              ),
              filled: true,
              fillColor: CustomColor.cardLightTextColor.withValues(alpha: 0.1),
              contentPadding: EdgeInsets.only(
                left: Dimensions.widthSize,
                right: Dimensions.widthSize,
                top: Dimensions.heightSize * .8,
                bottom: Dimensions.heightSize * .8,
              ),
              hintText: languageController.getTranslation(
                labelText ?? hintText,
              ),
              hintStyle: Get.isDarkMode
                  ? CustomStyle.darkHeading3TextStyle.copyWith(
                      color: CustomColor.blackColor.withValues(alpha: 0.3),
                      fontWeight: FontWeight.normal,
                      fontSize: Dimensions.headingTextSize5,
                    )
                  : CustomStyle.lightHeading3TextStyle.copyWith(
                      color: CustomColor.blackColor.withValues(alpha: 0.3),
                      fontWeight: FontWeight.normal,
                      fontSize: Dimensions.headingTextSize5,
                    ),
              suffixIcon: suffixIcon,
            ),
          ),
        ),
      ],
    );
  }
}
