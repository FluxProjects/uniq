// ignore_for_file: deprecated_member_use
import 'package:uniq/language/language_controller.dart';
import 'package:flutter/gestures.dart';

import '../../../../backend/local_storage/local_storage.dart';
import '../../../../controller/auth/sign_up/sign_up_controller.dart';
import '../../../../custom_assets/assets.gen.dart';
import '../../../../utils/basic_screen_imports.dart';
import '../../../../widgets/inputs/password_input_widget.dart';
import '../../../../widgets/others/custom_back_button.dart';
import '../../../../widgets/others/gradient_background_widget.dart';
import '/backend/utils/custom_loading_api.dart';

class SignUpScreenMobile extends StatelessWidget {
  SignUpScreenMobile({super.key});

  final Color signUpColor = Get.isDarkMode
      ? CustomColor.secondaryDarkColor
      : CustomColor.secondaryLightColor;
  final Color signUpTextColor = Get.isDarkMode
      ? CustomColor.primaryDarkTextColor
      : CustomColor.primaryLightTextColor;
  final controller = Get.put(SignUpController());
  final signUpFormKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _bodyWidget(context, controller),
      extendBodyBehindAppBar: true,
      appBar: PrimaryAppBar(
        appBar: AppBar(),
        title: TitleHeading2Widget(
          text: Strings.signUp.tr,
          fontWeight: FontWeight.bold,
        ),
        backgroundColor: CustomColor.transparentColor,
        elevation: 0,
        autoLeading: false,
        leading: CustomBackButton(
          onTap: () {
            Get.back();
          },
        ),
        appbarColor: CustomColor.transparentColor,
        centerTitle: false,
      ),
    );
  }

  GradientBackgroundWidget _bodyWidget(
    BuildContext context,
    SignUpController controller,
  ) {
    return GradientBackgroundWidget(
      backgroundImage: Assets.background.welcomeScreen.path,
      child: ListView(
        padding: EdgeInsets.symmetric(
          vertical: Dimensions.heightSize * 5,
          horizontal: Dimensions.widthSize * 2,
        ),
        children: [
          _welcomeTextWidget(context),
          _signUpWidget(context, controller),
          _alreadyHaveAnAccount(context, controller),
        ],
      ),
    );
  }

  //welcome Text Widget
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
          text: Strings.createAccount.tr,
          fontSize: Dimensions.headingTextSize1 - 2,
          fontWeight: FontWeight.bold,
          color: CustomColor.primaryLightColor,
        ),
        verticalSpace(Dimensions.heightSize * .75),
        TitleHeading5Widget(
          text: Strings.signUpSubTitle.tr,
          fontWeight: FontWeight.normal,
          textAlign: TextAlign.center,
          color: CustomColor.whiteColor.withValues(alpha: .70),
        ),
        verticalSpace(Dimensions.heightSize * 2.5),
      ],
    );
  }

  //sign Up Widget
  Column _signUpWidget(BuildContext context, SignUpController controller) {
    return Column(
      children: [
        _signUpInputWidget(context, controller),
        verticalSpace(Dimensions.heightSize * 2.5),
        _buttonWidget(context, controller),
        verticalSpace(Dimensions.heightSize * 1.5),
        _privacyPolicyWidget(context),
      ],
    );
  }

  //signUp text input more implementation to be done
  Form _signUpInputWidget(BuildContext context, SignUpController controller) {
    return Form(
      key: signUpFormKey,
      child: Column(
        children: [
          //name
          PrimaryTextInputWidget(
            hintText: Strings.firstName.tr,
            controller: controller.firstNameController,
            borderColor: signUpColor,
            color: signUpColor,
          ),
          verticalSpace(Dimensions.heightSize * 1.25),
          PrimaryTextInputWidget(
            hintText: Strings.lastName.tr,
            controller: controller.lastNameController,
            borderColor: signUpColor,
            color: signUpColor,
          ),
          verticalSpace(Dimensions.heightSize * 1.25),

          //email address
          PrimaryTextInputWidget(
            hintText: Strings.email.tr,
            keyboardType: TextInputType.emailAddress,
            controller: controller.emailAddressController,
            borderColor: signUpColor,
            color: signUpColor,
          ),
          verticalSpace(Dimensions.heightSize * 1.25),

          //phone number input widget
          // Country field hidden as per requirement (Default: Qatar)
          // PhoneNumberWithCountryCodeInputWidget(
          //   controller: controller.countryController,
          //   keyboardType: TextInputType.number,
          //   hintText: Strings.phoneNumber.tr,
          //   color: signUpColor,
          //   borderColor: Get.isDarkMode
          //       ? CustomColor.secondaryDarkColor
          //       : CustomColor.secondaryLightColor,
          // ),
          verticalSpace(Dimensions.heightSize * 1.25),
          // password input
          PasswordInputWidget(
            hintText: Strings.password.tr,
            controller: controller.passwordController,
            borderColor: signUpColor,
            color: signUpColor,
            suffixColor: Get.isDarkMode
                ? CustomColor.primaryBGDarkColor
                : CustomColor.primaryBGLightColor,
          ),
        ],
      ),
    );
    //phone number
  }

  // Sign Up Button
  Obx _buttonWidget(BuildContext context, controller) {
    return Obx(
      () => controller.isLoading
          ? const CustomLoadingAPI()
          : PrimaryButton(
              title: Strings.signUp.tr,
              onPressed: () {
                if (signUpFormKey.currentState!.validate()) {
                  controller.signUpProcessApi();
                }
              },
              borderColor: CustomColor.primaryLightColor,
              buttonColor: CustomColor.primaryLightColor,
            ),
    );
  }

  //Privacy Policy text
  Center _privacyPolicyWidget(BuildContext context) {
    return Center(
      child: TitleHeading5Widget(
        padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSize * .25),
        text: Strings.agreeToPrivacyPolicyText.tr,
        opacity: 0.55,
        textAlign: TextAlign.center,
      ),
    );
  }

  //?existing account text and signup clickable signup
  Container _alreadyHaveAnAccount(BuildContext context, controller) {
    return Container(
      alignment: Alignment.center,
      margin: EdgeInsets.only(top: Dimensions.paddingSize),
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: Get.find<LanguageController>().getTranslation(
                Strings.alreadyHaveAccount.tr,
              ),
              style: Get.isDarkMode
                  ? CustomStyle.darkHeading5TextStyle.copyWith(
                      fontWeight: FontWeight.normal,
                      fontSize: Dimensions.headingTextSize5 + 1,
                      color: CustomColor.primaryDarkTextColor.withValues(
                        alpha: .90,
                      ),
                    )
                  : CustomStyle.lightHeading4TextStyle.copyWith(
                      fontWeight: FontWeight.normal,
                      fontSize: Dimensions.headingTextSize5 + 1,
                      color: CustomColor.primaryLightTextColor.withValues(
                        alpha: .90,
                      ),
                    ),
            ),
            WidgetSpan(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: Dimensions.paddingSize * 0.1,
                ),
              ),
            ),
            TextSpan(
              text: Get.find<LanguageController>().getTranslation(
                Strings.signIn.tr,
              ),
              style: Get.isDarkMode
                  ? CustomStyle.darkHeading5TextStyle.copyWith(
                      fontSize: Dimensions.headingTextSize5 + 1,
                      fontWeight: FontWeight.w900,
                    )
                  : CustomStyle.lightHeading5TextStyle.copyWith(
                      fontSize: Dimensions.headingTextSize5 + 1,
                      fontWeight: FontWeight.w900,
                      color: CustomColor.primaryLightColor,
                    ),
              recognizer: TapGestureRecognizer()
                ..onTap = () {
                  controller.goToSignInScreen();
                },
            ),
          ],
        ),
      ),
    );
  }
}
