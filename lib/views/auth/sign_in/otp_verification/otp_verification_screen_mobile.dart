// ignore_for_file: deprecated_member_use
import '/backend/utils/custom_loading_api.dart';
import '/language/language_controller.dart';

import '../../../../controller/auth/sign_in/forgot_password_controller.dart';
import '../../../../controller/auth/sign_in/otp_verification_controller.dart';
import '../../../../routes/routes.dart';
import '../../../../utils/basic_screen_imports.dart';
import '../../../../widgets/inputs/otp_input.dart';
import '../../../../widgets/others/gradient_background_widget.dart';

class OtpVerificationScreenMobile extends StatelessWidget {
  OtpVerificationScreenMobile({super.key});

  final pinCodeForm = GlobalKey<FormState>();
  final controller = Get.put(OtpVerificationController());
  final forgotPasswordController = Get.put(ForgotPasswordController());

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Get.toNamed(Routes.signInScreen);
        return true;
      },
      child: Scaffold(body: _bodyWidget(context)),
    );
  }

  GradientBackgroundWidget _bodyWidget(BuildContext context) {
    return GradientBackgroundWidget(
      child: Padding(
        padding: EdgeInsets.only(
          left: Dimensions.paddingSize * .5,
          right: Dimensions.paddingSize * .5,
          top: Dimensions.paddingSize * 2.5,
        ),
        child: ListView(
          physics: const BouncingScrollPhysics(),
          children: [
            _otpVerificationTextWidget(context),
            _otpInputWidget(context, controller),
            _timerWidget(context),
            _submitButtonWidget(context),
          ],
        ),
      ),
    );
  }

  //text widget text: OTP Verification, subtitle text
  Column _otpVerificationTextWidget(BuildContext context) {
    return Column(
      children: [
        verticalSpace(Dimensions.heightSize * 10),
        TitleHeading1Widget(
          text: Strings.oTPVerification.tr,
          fontSize: Dimensions.headingTextSize1 - 2,
          fontWeight: FontWeight.bold,
          color: CustomColor.primaryBGLightColor,
        ),
        verticalSpace(Dimensions.heightSize * .80),
        TitleHeading5Widget(
          text:
              "${Get.find<LanguageController>().getTranslation(Strings.enterTheOTPCodeSendTo.tr)} "
              "${forgotPasswordController.maskEmail(forgotPasswordController.emailController.text.tr)} ",
          fontWeight: FontWeight.normal,
          textAlign: TextAlign.center,
          color: Get.isDarkMode
              ? CustomColor.primaryDarkTextColor.withValues(alpha: .50)
              : CustomColor.primaryLightTextColor.withValues(alpha: .50),
        ),
        verticalSpace(Dimensions.heightSize * 1.5),
      ],
    );
  }

  //otp input widget
  Form _otpInputWidget(
    BuildContext context,
    OtpVerificationController controller,
  ) {
    return Form(
      key: pinCodeForm,
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: Dimensions.marginSizeVertical * .25,
          horizontal: Dimensions.marginSizeVertical * 0.4,
        ),
        child: OtpInputTextFieldWidget(
          controller: controller.pinCodeController,
        ),
      ),
    );
  }

  //clock/timer widget
  Obx _timerWidget(BuildContext context) {
    return Obx(
      () => Column(
        children: [
          CustomTitleHeadingWidget(
            text:
                '0${controller.minuteRemaining.value}:${controller.secondsRemaining.value}',
            opacity: .70,
            style: Get.isDarkMode
                ? CustomStyle.darkHeading4TextStyle
                : CustomStyle.lightHeading4TextStyle,
          ),
          controller.secondsRemaining.value > 0
              ? SizedBox(height: Dimensions.heightSize * 2.5)
              : _textAndTextButtonWidget(context),
        ],
      ),
    );
  }

  //"didn't get code resend" text widget
  Container _textAndTextButtonWidget(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(
        top: Dimensions.marginSizeVertical * .75,
        bottom: Dimensions.marginSizeVertical,
      ),
      child: Wrap(
        alignment: WrapAlignment.center,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: Dimensions.widthSize * .50,
        children: [
          TitleHeading5Widget(
            text: Strings.didNotGetCode.tr,
            opacity: 0.60,
            fontWeight: FontWeight.normal,
          ),
          InkWell(
            onTap: controller.resendCode,
            child: TitleHeading5Widget(
              text: Strings.resend.tr,
              fontWeight: FontWeight.w900,
              color: CustomColor.primaryLightColor,
            ),
          ),
        ],
      ),
    );
  }

  //button widget
  Obx _submitButtonWidget(BuildContext context) {
    return Obx(
      () => controller.isLoading
          ? const CustomLoadingAPI()
          : Padding(
              padding: EdgeInsets.symmetric(
                horizontal: Dimensions.paddingSize * 0.5,
              ),
              child: PrimaryButton(
                title: Strings.submit.tr,
                onPressed: () {
                  if (pinCodeForm.currentState!.validate()) {
                    controller.emailVerificationProcess(
                      code: controller.pinCodeController.text,
                    );
                  }
                },
                borderColor: CustomColor.primaryLightColor,
                buttonColor: CustomColor.primaryLightColor,
              ),
            ),
    );
  }
}
