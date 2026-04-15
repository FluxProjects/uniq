// ignore_for_file: deprecated_member_use
import 'package:uniq/backend/utils/custom_loading_api.dart';

import '../../../../controller/auth/sign_in/forgot_password_controller.dart';
import '../../../../utils/basic_screen_imports.dart';
import '../../../../widgets/others/custom_back_button.dart';
import '../../../../widgets/others/gradient_background_widget.dart';

class ForgotPasswordScreenMobile extends StatelessWidget {
  ForgotPasswordScreenMobile({super.key});

  final forgotPasswordFormKey = GlobalKey<FormState>();
  final controller = Get.put(ForgotPasswordController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: _bodyWidget(context));
  }

  GradientBackgroundWidget _bodyWidget(BuildContext context) {
    return GradientBackgroundWidget(
      child: Padding(
        padding: EdgeInsets.only(
          left: Dimensions.paddingSize - 2,
          right: Dimensions.paddingSize - 2,
          top: Dimensions.paddingSize,
        ),
        child: ListView(
          physics: const BouncingScrollPhysics(),
          children: [
            Column(
              children: [
                CustomBackButton(
                  onTap: () {
                    Get.back();
                  },
                ),
                _forgotPasswordTextWidget(context),
                _inputWidget(context, controller),
              ],
            ),
          ],
        ),
      ),
    );
  }

  //forgot Password Text Widget
  Column _forgotPasswordTextWidget(BuildContext context) {
    return Column(
      children: [
        verticalSpace(Dimensions.heightSize * 10),
        TitleHeading1Widget(
          text: Strings.forgotPasswordText.tr,
          fontSize: Dimensions.headingTextSize1 - 2,
          fontWeight: FontWeight.bold,
          color: CustomColor.primaryBGLightColor,
        ),
        verticalSpace(Dimensions.heightSize * .75),
        TitleHeading5Widget(
          padding: EdgeInsets.symmetric(
            horizontal: Dimensions.paddingSize * .25,
          ),
          text: Strings.forgotPasswordTitle.tr,
          fontWeight: FontWeight.normal,
          textAlign: TextAlign.center,
          color: CustomColor.primaryBGLightColor.withValues(alpha: .50),
        ),
        verticalSpace(Dimensions.heightSize * 3),
      ],
    );
  }

  //input Widget
  Column _inputWidget(
    BuildContext context,
    ForgotPasswordController controller,
  ) {
    return Column(
      children: [
        _recoveryEmailInputWidget(context, controller),
        verticalSpace(Dimensions.heightSize * 1.2),
      ],
    );
  }

  //recovery Email Input Widget
  Column _recoveryEmailInputWidget(
    BuildContext context,
    ForgotPasswordController controller,
  ) {
    return Column(
      children: [
        _emailInputWidget(context, controller),
        verticalSpace(Dimensions.heightSize * 2.5),
        _buttonWidget(context, controller),
      ],
    );
  }

  //email Input Widget
  Form _emailInputWidget(
    BuildContext context,
    ForgotPasswordController controller,
  ) {
    return Form(
      key: forgotPasswordFormKey,
      child: Column(
        children: [
          PrimaryTextInputWidget(
            keyboardType: TextInputType.emailAddress,
            hintText: Strings.email.tr,
            controller: controller.emailController,
            borderColor: Get.isDarkMode
                ? CustomColor.secondaryDarkColor
                : CustomColor.secondaryLightColor,
            color: Get.isDarkMode
                ? CustomColor.secondaryDarkColor
                : CustomColor.secondaryLightColor,
          ),
          verticalSpace(Dimensions.heightSize * .80),
        ],
      ),
    );
  }

  //button named continue
  Obx _buttonWidget(BuildContext context, ForgotPasswordController controller) {
    return Obx(
      () => controller.isLoading
          ? const CustomLoadingAPI()
          : PrimaryButton(
              title: Strings.continueText.tr,
              onPressed: () {
                if (forgotPasswordFormKey.currentState!.validate()) {
                  controller.forgotPasswordProcess(
                    email: controller.emailController.text,
                  );
                }
              },
              borderColor: CustomColor.primaryLightColor,
              buttonColor: CustomColor.primaryLightColor,
            ),
    );
  }
}
