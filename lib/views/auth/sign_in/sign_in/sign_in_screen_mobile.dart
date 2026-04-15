// ignore_for_file: deprecated_member_use
import 'package:uniq/backend/utils/custom_loading_api.dart';
import 'package:uniq/language/language_controller.dart';
import 'package:flutter/gestures.dart';

import '../../../../controller/auth/sign_in/sign_in_controller.dart';
import '../../../../backend/local_storage/local_storage.dart';
import '../../../../custom_assets/assets.gen.dart';
import '../../../../utils/basic_screen_imports.dart';
import '../../../../widgets/inputs/password_input_widget.dart';
import '../../../../widgets/others/gradient_background_widget.dart';

class SignInScreenMobile extends StatelessWidget {
  SignInScreenMobile({super.key});

  final controller = Get.put(SignInController());
  final logInFormKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: _bodyWidget(context));
  }

  GradientBackgroundWidget _bodyWidget(BuildContext context) {
    return GradientBackgroundWidget(
      backgroundImage: Assets.background.welcomeScreen.path,
      child: Padding(
        padding: EdgeInsets.only(
          left: Dimensions.paddingSize * .75,
          right: Dimensions.paddingSize * .75,
          top: Dimensions.paddingSize * .5,
        ),
        child: ListView(
          children: [
            _welcomeTextWidget(context),
            _loginWidget(context, controller),
            _newUserWidget(context, controller),
          ],
        ),
      ),
    );
  }

  //Welcome title and subtitle text
  Column _welcomeTextWidget(BuildContext context) {
    return Column(
      children: [
        if (LocalStorage.getLogoImage().isNotEmpty)
          Image.network(
            LocalStorage.getLogoImage(),
            height: MediaQuery.of(context).size.height * .19,
            width: MediaQuery.of(context).size.width * 0.6,
          ),
        verticalSpace(Dimensions.heightSize * 2),
        TitleHeading1Widget(
          text: Strings.welcomeTitleText.tr,
          fontSize: Dimensions.headingTextSize2 + 2,
          fontWeight: FontWeight.bold,
          color: CustomColor.primaryLightColor,
        ),
        verticalSpace(Dimensions.heightSize * .75),
        TitleHeading5Widget(
          text: Strings.welcomeSubTitleText.tr,
          fontWeight: FontWeight.normal,
          textAlign: TextAlign.center,
          color: CustomColor.whiteColor.withValues(alpha: .70),
        ),
        verticalSpace(Dimensions.heightSize * 4.5 + 2),
      ],
    );
  }

  //login widget's collection
  Column _loginWidget(BuildContext context, SignInController controller) {
    return Column(
      children: [
        _loginInputWidget(context, controller),
        _buttonWidget(context, controller),
        verticalSpace(Dimensions.heightSize * 1.2),
        _forgotPasswordWidget(context, controller),
      ],
    );
  }

  // email password input field
  Form _loginInputWidget(BuildContext context, SignInController controller) {
    return Form(
      key: logInFormKey,
      child: Column(
        children: [
          PrimaryTextInputWidget(
            keyboardType: TextInputType.emailAddress,
            hintText: Strings.email.tr,
            controller: controller.usernameController,
            borderColor: Get.isDarkMode
                ? CustomColor.secondaryDarkColor
                : CustomColor.secondaryLightColor,
            color: Get.isDarkMode
                ? CustomColor.secondaryDarkColor
                : CustomColor.secondaryLightColor,
          ),
          verticalSpace(Dimensions.heightSize + 3),
          PasswordInputWidget(
            hintText: Strings.password.tr,
            controller: controller.passwordController,
            borderColor: Get.isDarkMode
                ? CustomColor.secondaryDarkColor
                : CustomColor.secondaryLightColor,
            color: Get.isDarkMode
                ? CustomColor.secondaryDarkColor
                : CustomColor.secondaryLightColor,
            suffixColor: CustomColor.primaryBGLightColor,
          ),
          verticalSpace(Dimensions.heightSize * 2.5),
        ],
      ),
    );
  }

  // Sign In Button
  Column _buttonWidget(BuildContext context, controller) {
    return Column(
      children: [
        Obx(
          () => controller.isLoading
              ? const CustomLoadingAPI()
              : PrimaryButton(
                  height: Dimensions.buttonHeight * 0.85,
                  title: Strings.signIn.tr,
                  onPressed: () {
                    if (logInFormKey.currentState!.validate()) {
                      controller.signInProcess();
                    }
                  },
                  borderColor: CustomColor.primaryLightColor,
                  buttonColor: CustomColor.primaryLightColor,
                ),
        ),
        verticalSpace(Dimensions.heightSize * .5),
      ],
    );
  }

  //forgot password text button
  GestureDetector _forgotPasswordWidget(
    BuildContext context,
    SignInController controller,
  ) {
    return GestureDetector(
      onTap: () {
        controller.goToForgotPasswordScreen();
      },
      child: Center(
        child: CustomTitleHeadingWidget(
          text: Strings.forgotPassword.tr,
          opacity: .50,
          style: Get.isDarkMode
              ? CustomStyle.darkHeading4TextStyle
              : CustomStyle.lightHeading4TextStyle.copyWith(
                  color: CustomColor.primaryLightColor,
                ),
        ),
      ),
    );
  }

  //new to UniQ text and signup text button
  Center _newUserWidget(BuildContext context, controller) {
    return Center(
      child: Container(
        margin: EdgeInsets.only(
          top: Dimensions.paddingSize * 1.5 + 2,
          bottom: Dimensions.paddingSize,
        ),
        child: RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: Get.find<LanguageController>().getTranslation(
                  Strings.newToUniQ.tr,
                ),
                style: Get.isDarkMode
                    ? CustomStyle.darkHeading5TextStyle.copyWith(
                        color: CustomColor.primaryDarkTextColor.withValues(
                          alpha: .70,
                        ),
                      )
                    : CustomStyle.lightHeading5TextStyle.copyWith(
                        color: CustomColor.primaryLightTextColor.withValues(
                          alpha: .70,
                        ),
                      ),
              ),
              TextSpan(
                text:
                    " ${Get.find<LanguageController>().getTranslation(Strings.signUp.tr)}",
                style: Get.isDarkMode
                    ? CustomStyle.darkHeading4TextStyle.copyWith(
                        fontWeight: FontWeight.bold,
                        color: CustomColor.secondaryDarkTextColor,
                      )
                    : CustomStyle.lightHeading4TextStyle.copyWith(
                        fontWeight: FontWeight.bold,
                        color: CustomColor.primaryLightColor,
                      ),
                recognizer: TapGestureRecognizer()
                  ..onTap = () {
                    controller.goToSignUpScreen();
                  },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
