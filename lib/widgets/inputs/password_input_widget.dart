import 'package:uniq/language/language_controller.dart';

import '../../utils/basic_widget_imports.dart';

class PasswordInputWidget extends StatefulWidget {
  const PasswordInputWidget({
    super.key,
    required this.controller,
    required this.hintText,
    this.keyboardType,
    this.readOnly = false,
    this.focusedBorderWidth = 1.2,
    this.enabledBorderWidth = 1,
    this.color = Colors.white,
    required this.borderColor,
    this.suffixColor = Colors.white,
  });

  final TextEditingController controller;
  final String hintText;
  final TextInputType? keyboardType;
  final bool? readOnly;
  final Color? color;
  final double focusedBorderWidth;
  final double enabledBorderWidth;
  final Color borderColor;
  final Color? suffixColor;

  @override
  State<PasswordInputWidget> createState() => _PasswordInputWidgetState();
}

class _PasswordInputWidgetState extends State<PasswordInputWidget> {
  bool isVisibility = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: TextFormField(
            readOnly: false,
            style: CustomStyle.lightHeading3TextStyle.copyWith(
              color: CustomColor.primaryLightColor,
            ),
            controller: widget.controller,
            keyboardType: widget.keyboardType,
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
                borderRadius: BorderRadius.circular(Dimensions.radius),
                borderSide: BorderSide(
                  color: widget.borderColor.withValues(alpha: 0.4),
                  width: widget.enabledBorderWidth,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: widget.borderColor,
                  width: widget.focusedBorderWidth,
                ),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(Dimensions.radius * 0.5),
                borderSide: const BorderSide(color: Colors.red, width: 1),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(Dimensions.radius * 0.5),
                borderSide: const BorderSide(color: Colors.red, width: 1),
              ),
              filled: true,
              fillColor: widget.color,
              contentPadding: const EdgeInsets.only(
                left: 20,
                right: 10,
                top: 20,
                bottom: 10,
              ),
              hintText: Get.find<LanguageController>().getTranslation(
                widget.hintText,
              ),
              hintStyle: Get.isDarkMode
                  ? CustomStyle.darkHeading4TextStyle.copyWith(
                      color: CustomColor.primaryDarkTextColor.withValues(
                        alpha: 0.7,
                      ),
                      fontWeight: FontWeight.w500,
                      fontSize: Dimensions.headingTextSize4 + 1,
                    )
                  : CustomStyle.lightHeading4TextStyle.copyWith(
                      color: CustomColor.primaryLightTextColor.withValues(
                        alpha: 0.7,
                      ),
                      fontWeight: FontWeight.w500,
                      fontSize: Dimensions.headingTextSize4 + 1,
                    ),
              suffixIcon: IconButton(
                icon: Icon(
                  isVisibility ? Icons.visibility_off : Icons.visibility,
                  color: widget.suffixColor?.withValues(alpha: 0.3),
                  size: Dimensions.iconSizeDefault,
                ),
                color: widget.color,
                onPressed: () {
                  setState(() {
                    isVisibility = !isVisibility;
                  });
                },
              ),
            ),
            obscureText: isVisibility,
          ),
        ),
      ],
    );
  }
}
