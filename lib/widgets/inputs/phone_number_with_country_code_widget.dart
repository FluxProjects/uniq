import 'package:country_code_picker/country_code_picker.dart';

import '../../controller/auth/sign_up/sign_up_controller.dart';
import '../../controller/basic_settings/basic_settings_controller.dart';
import '../../utils/basic_screen_imports.dart';

class PhoneNumberWithCountryCodeInputWidget extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final TextInputType? keyboardType;
  final bool readOnly;
  final Color? color;
  final double focusedBorderWidth;
  final double enabledBorderWidth;
  final Color borderColor;

  final VoidCallback? onTap;
  final signUpController = Get.put(SignUpController());
  final basicSettingController = Get.put(BasicSettingsController());

  PhoneNumberWithCountryCodeInputWidget({
    super.key,
    required this.controller,
    required this.hintText,
    this.keyboardType,
    this.readOnly = false,
    this.focusedBorderWidth = 1.2,
    this.enabledBorderWidth = 1,
    this.color = Colors.white,
    required this.borderColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    controller.text = 'US';
    return SizedBox(
      width: double.infinity,
      child: Container(
        height: Dimensions.inputBoxHeight * .7625,
        decoration: BoxDecoration(
          color: Get.isDarkMode
              ? CustomColor.secondaryDarkColor
              : CustomColor.secondaryLightColor,
          borderRadius: BorderRadius.circular(Dimensions.radius),
        ),
        child: Row(
          mainAxisAlignment: mainStart,
          children: [
            Expanded(
              child: Obx(
                () =>
                    basicSettingController.isCountryLoading ||
                        basicSettingController.isLoading
                    ? Container()
                    : CountryCodePicker(
                        initialSelection: 'US',
                        showFlag: false,
                        showOnlyCountryWhenClosed: true,
                        showCountryOnly: true,
                        onChanged: (val) {
                          controller.text = val.name!;
                        },
                        countryList: basicSettingController.jsonList,
                        padding: EdgeInsets.zero,
                        dialogBackgroundColor: Theme.of(context).primaryColor,

                        showFlagDialog: false,
                        showDropDownButton: false,
                        textStyle: TextStyle(
                          color: Get.isDarkMode
                              ? CustomColor.primaryDarkTextColor.withValues(
                                  alpha: .20,
                                )
                              : CustomColor.primaryLightColor,
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
