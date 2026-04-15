import 'package:uniq/language/language_controller.dart';

import '../utils/basic_screen_imports.dart';

class DialogHelper {
  static void show({
    required BuildContext context,
    required String title,
    required String subTitle,
    required String actionText,
    required VoidCallback action,
  }) {
    bool isBigText =
        Get.find<LanguageController>().getTranslation(actionText).length > 8;
    bool isBigText2 =
        Get.find<LanguageController>().getTranslation(Strings.cancel).length >
        8;
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: CustomColor.primaryLightColor.withValues(alpha: 0.2),
          alignment: Alignment.center,
          insetPadding: EdgeInsets.all(Dimensions.paddingSize * 0.3),
          contentPadding: EdgeInsets.zero,
          clipBehavior: Clip.antiAliasWithSaveLayer,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          content: Builder(
            builder: (context) {
              var width = MediaQuery.of(context).size.width;
              return Container(
                width: width * 0.84,
                margin: EdgeInsets.all(Dimensions.paddingSize * 0.5),
                padding: EdgeInsets.all(Dimensions.paddingSize * 0.9),
                decoration: BoxDecoration(
                  color: CustomColor.whiteColor,
                  borderRadius: BorderRadius.circular(Dimensions.radius * 1.4),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: crossCenter,
                  children: [
                    SizedBox(height: Dimensions.heightSize * 2),
                    TitleHeading2Widget(
                      text: title,
                      color: CustomColor.primaryDarkScaffoldBackgroundColor,
                    ),
                    verticalSpace(Dimensions.heightSize * 1),
                    TitleHeading4Widget(
                      text: subTitle,
                      color: CustomColor.primaryDarkScaffoldBackgroundColor
                          .withValues(alpha: .8),
                    ),
                    verticalSpace(Dimensions.heightSize * 1),
                    if (isBigText || isBigText2) ...[
                      PrimaryButton(
                        title: Strings.cancel.tr,
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        fontSize: Dimensions.headingTextSize3,
                        borderColor: CustomColor.primaryLightColor,
                        buttonColor: CustomColor.primaryLightColor,
                      ),
                      verticalSpace(Dimensions.heightSize),
                      PrimaryButton(
                        title: actionText,
                        fontSize: Dimensions.headingTextSize3,
                        onPressed: action,
                        borderColor: CustomColor.primaryLightColor,
                        buttonColor: CustomColor.primaryLightColor,
                      ),
                    ] else ...[
                      Row(
                        children: [
                          Expanded(
                            child: SizedBox(
                              width: MediaQuery.of(context).size.width * .25,
                              child: PrimaryButton(
                                title: Strings.cancel.tr,
                                fontSize: Dimensions.headingTextSize3,
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                borderColor: CustomColor.primaryLightColor,
                                buttonColor: CustomColor.primaryLightColor,
                              ),
                            ),
                          ),
                          horizontalSpace(Dimensions.widthSize),
                          Expanded(
                            child: SizedBox(
                              width: MediaQuery.of(context).size.width * .25,
                              child: PrimaryButton(
                                title: actionText,
                                fontSize: Dimensions.headingTextSize3,
                                onPressed: action,
                                borderColor: CustomColor.primaryLightColor,
                                buttonColor: CustomColor.primaryLightColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }
}
