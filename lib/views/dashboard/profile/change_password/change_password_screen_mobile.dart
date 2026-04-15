import '../../../../controller/navigation/profile/change_password_screen_controller.dart';
import '../../../../utils/basic_screen_imports.dart';
import '../../../../widgets/inputs/password_input_widget.dart';
import '../../../../widgets/others/custom_back_button.dart';
import '../../../../widgets/others/gradient_background_widget.dart';
import '/backend/utils/custom_loading_api.dart';

class ChangePasswordScreenMobile extends StatelessWidget {
  ChangePasswordScreenMobile({super.key});

  final controller = Get.put(ChangePasswordScreenController());
  final formKey = GlobalKey<FormState>();
  final Color secondaryLightOrDarkColor = Get.isDarkMode
      ? CustomColor.secondaryDarkColor
      : CustomColor.secondaryLightColor;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _bodyWidget(context),
      extendBodyBehindAppBar: true,
      appBar: PrimaryAppBar(
        appBar: AppBar(),
        title: TitleHeading2Widget(
          text: Strings.changePassword.tr,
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

  GradientBackgroundWidget _bodyWidget(BuildContext context) {
    return GradientBackgroundWidget(
      child: ListView(
        padding: EdgeInsets.symmetric(
          horizontal: Dimensions.paddingSize,
          vertical: Dimensions.paddingSize * 2.5,
        ),
        children: [
          _passwordInputFieldWidget(context, controller),
          _buttonWidget(context, controller),
        ],
      ),
    );
  }

  //password input field
  Form _passwordInputFieldWidget(
    BuildContext context,
    ChangePasswordScreenController controller,
  ) {
    return Form(
      key: formKey,
      child: Column(
        children: [
          verticalSpace(Dimensions.heightSize * 5),
          //enter old pass
          _oldPasswordInputWidget(context),
          //enter new password
          _newPasswordInputFieldWidget(context),
          //reenter new password
          _confirmNewPasswordInputFieldWidget(context),
        ],
      ),
    );
  }

  //button widget
  Padding _buttonWidget(
    BuildContext context,
    ChangePasswordScreenController controller,
  ) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: Dimensions.paddingSize * 3),
      child: Obx(
        () => controller.isLoading
            ? const CustomLoadingAPI()
            : PrimaryButton(
                title: Strings.changePassword.tr,
                onPressed: () {
                  controller.changePasswordProcess();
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

  Widget _oldPasswordInputWidget(BuildContext context) {
    return PasswordInputWidget(
      hintText: Strings.currentPassword.tr,
      controller: controller.oldPasswordController,
      borderColor: secondaryLightOrDarkColor,
      color: secondaryLightOrDarkColor,
      suffixColor: Get.isDarkMode
          ? CustomColor.primaryBGDarkColor
          : CustomColor.primaryBGLightColor,
    ).paddingOnly(bottom: Dimensions.heightSize);
  }

  Widget _newPasswordInputFieldWidget(BuildContext context) {
    return PasswordInputWidget(
      hintText: Strings.newPassword.tr,
      controller: controller.newPasswordController,
      borderColor: secondaryLightOrDarkColor,
      color: secondaryLightOrDarkColor,
      suffixColor: Get.isDarkMode
          ? CustomColor.primaryBGDarkColor
          : CustomColor.primaryBGLightColor,
    ).paddingOnly(bottom: Dimensions.heightSize);
  }

  PasswordInputWidget _confirmNewPasswordInputFieldWidget(
    BuildContext context,
  ) {
    return PasswordInputWidget(
      hintText: Strings.confirmNewPassword.tr,
      controller: controller.confirmPasswordController,
      borderColor: secondaryLightOrDarkColor,
      color: secondaryLightOrDarkColor,
      suffixColor: Get.isDarkMode
          ? CustomColor.primaryBGDarkColor
          : CustomColor.primaryBGLightColor,
    );
  }
}
