import 'package:uniq/backend/utils/custom_loading_api.dart';

import '../../../../controller/auth/sign_in/reset_password_controller.dart';
import '../../../../controller/auth/sign_in/sign_in_controller.dart';
import '../../../../utils/basic_screen_imports.dart';
import '../../../../widgets/inputs/password_input_widget.dart';
import '../../../../widgets/others/gradient_background_widget.dart';

class ResetPasswordScreenMobile extends StatelessWidget {
  ResetPasswordScreenMobile({super.key});

  final resetPasswordFormKey = GlobalKey<FormState>();
  final signInController = Get.put(SignInController());
  final controller = Get.put(ResetPasswordController());

  final Color secondaryLightOrDarkColor = Get.isDarkMode
      ? CustomColor.secondaryDarkColor
      : CustomColor.secondaryLightColor;

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: _bodyWidget(context));
  }

  GradientBackgroundWidget _bodyWidget(BuildContext context) {
    return GradientBackgroundWidget(
      child: ListView(
        padding: EdgeInsets.only(
          left: Dimensions.paddingSize * .75,
          right: Dimensions.paddingSize * .75,
          top: Dimensions.paddingSize * 3.5,
        ),
        physics: const BouncingScrollPhysics(),
        children: [
          _textWidget(context),
          _passwordInputFieldWidget(context, controller),
          _buttonWidget(context, controller),
        ],
      ),
    );
  }

  //reset password and identity verified Text widget
  Container _textWidget(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(
        top: Dimensions.paddingSize * 3,
        bottom: Dimensions.paddingSize,
      ),
      alignment: Alignment.center,
      constraints: BoxConstraints(
        minHeight: MediaQuery.of(context).size.height * 0.15,
      ),
      child: Column(
        mainAxisAlignment: mainCenter,
        children: [
          TitleHeading1Widget(
            text: Strings.resetPassword.tr,
            fontWeight: FontWeight.bold,
            fontSize: Dimensions.headingTextSize1 - 2,
          ),
          verticalSpace(Dimensions.paddingSize * .35),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: Dimensions.widthSize),
            child: TitleHeading5Widget(
              text: Strings.identityVerification.tr,
              opacity: .60,
              fontWeight: FontWeight.normal,
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  //password Input Field Widget
  Form _passwordInputFieldWidget(
    BuildContext context,
    ResetPasswordController controller,
  ) {
    return Form(
      key: resetPasswordFormKey,
      child: Column(
        children: [
          PasswordInputWidget(
            hintText: Strings.newPassword.tr,
            controller: controller.newPasswordController,
            borderColor: secondaryLightOrDarkColor,
            color: secondaryLightOrDarkColor,
            suffixColor: Get.isDarkMode
                ? CustomColor.primaryBGDarkColor
                : CustomColor.primaryBGLightColor,
          ),
          verticalSpace(Dimensions.paddingSize * .65),
          PasswordInputWidget(
            hintText: Strings.confirmNewPassword.tr,
            controller: controller.confirmPasswordController,
            borderColor: secondaryLightOrDarkColor,
            color: secondaryLightOrDarkColor,
            suffixColor: Get.isDarkMode
                ? CustomColor.primaryBGDarkColor
                : CustomColor.primaryBGLightColor,
          ),
        ],
      ),
    );
  }

  Padding _buttonWidget(
    BuildContext context,
    ResetPasswordController controller,
  ) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: Dimensions.paddingSize * 1.65),
      child: Obx(
        () => controller.isLoading
            ? const CustomLoadingAPI()
            : PrimaryButton(
                title: Strings.changePassword.tr,
                onPressed: () {
                  if ((resetPasswordFormKey.currentState!.validate())) {
                    controller.resetPasswordPrecess(
                      password: controller.newPasswordController.text,
                      passwordConfirmation:
                          controller.confirmPasswordController.text,
                    );
                  }
                },
                borderColor: Get.isDarkMode
                    ? CustomColor.primaryDarkColor
                    : CustomColor.primaryLightColor,
                buttonColor: Get.isDarkMode
                    ? CustomColor.primaryDarkColor
                    : CustomColor.primaryLightColor,
              ),
      ),
    );
  }
}
