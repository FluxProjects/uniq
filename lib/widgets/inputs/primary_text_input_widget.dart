import 'package:uniq/language/language_controller.dart';

import '../../utils/basic_widget_imports.dart';

class PrimaryTextInputWidget extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final TextInputType? keyboardType;
  final bool? readOnly;
  final Color? color;
  final double focusedBorderWidth;
  final double enabledBorderWidth;
  final Color borderColor;
  final Widget? suffixIcon;
  final VoidCallback? onTap;
  final Function(String)? onFieldSubmitted;
  final Function(String)? onChanged;
  final int maxLines;

  const PrimaryTextInputWidget({
    super.key,
    required this.controller,
    required this.hintText,
    this.keyboardType,
    this.readOnly = false,
    this.focusedBorderWidth = 1.2,
    this.enabledBorderWidth = 1,
    this.color = Colors.transparent,
    required this.borderColor,
    this.suffixIcon,
    this.onTap,
    this.onFieldSubmitted,
    this.onChanged,
    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: TextFormField(
            maxLines: maxLines,
            style: CustomStyle.darkHeading4TextStyle.copyWith(
              color: CustomColor.primaryLightColor,
            ),
            readOnly: readOnly!,
            controller: controller,
            keyboardType: keyboardType,
            onFieldSubmitted: onFieldSubmitted,
            onChanged: onChanged,
            validator: (String? value) {
              if (value!.isEmpty) {
                return Get.find<LanguageController>().getTranslation(
                  Strings.pleaseFillOutTheField,
                );
              } else {
                return null;
              }
            },
            decoration: InputDecoration(
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(Dimensions.radius * 0.7),
                borderSide: BorderSide(
                  color: CustomColor.primaryLightColor.withOpacity(0.2),
                  width: enabledBorderWidth,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(Dimensions.radius * 0.7),
                borderSide: BorderSide(
                  color: CustomColor.primaryLightColor,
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
              fillColor: color == Colors.transparent
                  ? CustomColor.primaryLightColor.withOpacity(0.05)
                  : color,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 16,
              ),
              hintText: Get.find<LanguageController>().getTranslation(hintText),
              hintStyle: CustomStyle.darkHeading4TextStyle.copyWith(
                color: CustomColor.whiteColor.withOpacity(0.5),
                fontWeight: FontWeight.w400,
                fontSize: Dimensions.headingTextSize4,
              ),
              suffixIcon: suffixIcon ?? const SizedBox.shrink(),
            ),
          ),
        ),
        // CustomSize.heightBetween()
      ],
    );
  }
}
