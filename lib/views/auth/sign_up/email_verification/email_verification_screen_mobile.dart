// ignore_for_file: deprecated_member_use
import '/backend/utils/custom_loading_api.dart';
import '/language/language_controller.dart';

import '../../../../controller/auth/sign_up/email_verification_controller.dart';
import '../../../../controller/auth/sign_up/sign_up_controller.dart';
import '../../../../utils/basic_screen_imports.dart';
import '../../../../widgets/inputs/otp_input.dart';
import '../../../../widgets/others/custom_back_button.dart';
import '../../../../widgets/others/gradient_background_widget.dart';

class EmailVerificationScreenMobile extends StatelessWidget {
  EmailVerificationScreenMobile({super.key});

  final controller = Get.put(SignUpController());
  final codeVerificationController = Get.put(EmailVerificationController());
  final otpPinCodeForm = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: _bodyWidget(context));
  }

  GradientBackgroundWidget _bodyWidget(BuildContext context) {
    return GradientBackgroundWidget(
      child: ListView(
        padding: EdgeInsets.only(
          left: Dimensions.paddingSize * .5,
          right: Dimensions.paddingSize * .5,
          top: Dimensions.paddingSize * 1.5,
        ),
        physics: const BouncingScrollPhysics(),
        children: [
          verticalSpace(Dimensions.heightSize),
          CustomBackButton(
            onTap: () {
              Get.back();
            },
          ),
          _emailVerificationTextWidget(context),
          _codeInputWidget(context, codeVerificationController),
          _timerWidget(context),
          _submitButtonWidget(context),
        ],
      ),
    );
  }

  //email Verification Text Widget
  Column _emailVerificationTextWidget(BuildContext context) {
    return Column(
      children: [
        verticalSpace(Dimensions.heightSize * 10),
        TitleHeading2Widget(
          text: Strings.emailVerification.tr,
          fontSize: Dimensions.headingTextSize2 + 2,
          fontWeight: FontWeight.bold,
          color: CustomColor.primaryBGLightColor,
        ),
        verticalSpace(Dimensions.heightSize * .80),
        TitleHeading5Widget(
          text:
              "${Get.find<LanguageController>().getTranslation(Strings.enterTheOTPCodeSendTo.tr)} "
              "${controller.maskEmail(controller.emailAddressController.text.tr)} ",
          fontWeight: FontWeight.normal,
          textAlign: TextAlign.center,
          color: CustomColor.primaryBGLightColor.withValues(alpha: .30),
        ),
        verticalSpace(Dimensions.heightSize * 1.5),
      ],
    );
  }

  //code  input widget
  Form _codeInputWidget(
    BuildContext context,
    EmailVerificationController controller,
  ) {
    return Form(
      key: otpPinCodeForm,
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: Dimensions.marginSizeVertical,
          horizontal: Dimensions.marginSizeVertical * 0.5,
        ),
        child: OtpInputTextFieldWidget(
          controller: codeVerificationController.codeController,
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
                '0${codeVerificationController.minuteRemaining.value}:${codeVerificationController.secondsRemaining.value}',
            opacity: .40,
            style: Get.isDarkMode
                ? CustomStyle.darkHeading4TextStyle.copyWith(
                    fontWeight: FontWeight.normal,
                  )
                : CustomStyle.lightHeading4TextStyle.copyWith(
                    fontWeight: FontWeight.normal,
                  ),
          ),
          codeVerificationController.secondsRemaining.value > 0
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
        top: Dimensions.heightSize * 2.5,
        bottom: Dimensions.heightSize,
      ),
      child: Wrap(
        alignment: WrapAlignment.center,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: Dimensions.widthSize * .50,
        children: [
          TitleHeading5Widget(
            text: Strings.didNotGetCode.tr,
            fontWeight: FontWeight.w900,
            opacity: 0.60,
          ),
          Obx(
            () => codeVerificationController.resendLoading
                ? const CustomLoadingAPI()
                : InkWell(
                    onTap: codeVerificationController.resendCode,
                    child: TitleHeading5Widget(
                      text: Strings.resend.tr,
                      fontWeight: FontWeight.w900,
                      color: CustomColor.primaryLightColor,
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  //button widget
  Padding _submitButtonWidget(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: Dimensions.paddingSize * .5,
        vertical: Dimensions.paddingSize,
      ),
      child: Obx(
        () => codeVerificationController.isLoading
            ? const CustomLoadingAPI()
            : PrimaryButton(
                title: Strings.submit.tr,
                onPressed: () {
                  if (otpPinCodeForm.currentState!.validate()) {
                    codeVerificationController.emailVerificationProcess(
                      code: codeVerificationController.codeController.text,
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
