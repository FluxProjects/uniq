import 'package:uniq/backend/local_storage/local_storage.dart';

import '../../controller/profile/welcome_screen_controller.dart';
import '../../custom_assets/assets.gen.dart';
import '../../utils/basic_screen_imports.dart';

class WelcomeScreenMobile extends StatelessWidget {
  WelcomeScreenMobile({super.key});

  final controller = Get.put(WelcomeScreenController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _bodyWidget(context),
      backgroundColor: CustomColor.gradientBlackColor,
    );
  }

  // body widget contain all the widgets
  Container _bodyWidget(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(Assets.background.welcomeScreen.path),
          fit: BoxFit.fill,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.only(
          left: Dimensions.paddingSize,
          right: Dimensions.paddingSize,
          top: Dimensions.paddingSize * 3.6,
        ),
        child: _welcomeWidget(context),
      ),
    );
  }

  // welcome message and sign in and sign out input
  ListView _welcomeWidget(BuildContext context) {
    return ListView(
      children: [
        _logoAndSloganWidget(context),
        _titleSubTitleTextWidget(context),
        _loginButtonsWidget(context),
      ],
    );
  }

  //app logo and slogan widget
  Column _logoAndSloganWidget(BuildContext context) {
    return Column(
      children: [
        if (LocalStorage.getLogoImage().isNotEmpty)
          Image.network(
            LocalStorage.getLogoImage(),
            height: MediaQuery.of(context).size.height * .19,
            width: MediaQuery.of(context).size.width * 0.6,
          ),
        verticalSpace(Dimensions.heightSize * 1.1),
        TitleHeading2Widget(
          text: Strings.slogan.tr,
          fontSize: Dimensions.headingTextSize2 - 2,
          color: Get.isDarkMode
              ? CustomColor.secondaryDarkTextColor
              : CustomColor.primaryLightColor,
          fontWeight: FontWeight.normal,
        ),
        verticalSpace(Dimensions.heightSize * 3),
      ],
    );
  }

  //Welcome Title and subtitle text Widget
  Column _titleSubTitleTextWidget(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        verticalSpace(Dimensions.heightSize * 3.5),
        TitleHeading2Widget(
          text: Strings.welcomeTitle.tr,
          fontSize: Dimensions.headingTextSize2 + 2,
          fontWeight: FontWeight.bold,
          textAlign: TextAlign.center,
        ),
        verticalSpace(Dimensions.heightSize * .75),
        TitleHeading5Widget(
          fontWeight: FontWeight.normal,
          textAlign: TextAlign.center,
          text: Strings.welcomeSubTitle.tr,
          opacity: 0.5,
        ),
        verticalSpace(Dimensions.heightSize * 3),
      ],
    );
  }

  //sign in and sign up button
  Column _loginButtonsWidget(BuildContext context) {
    return Column(
      children: [
        PrimaryButton(
          title: Strings.signIn.tr,
          fontWeight: FontWeight.w500,
          fontSize: Dimensions.headingTextSize2 + 2,
          onPressed: () {
            controller.goToSignInScreen();
          },
          borderColor: CustomColor.primaryLightColor,
          buttonColor: CustomColor.primaryLightColor,
        ),
        verticalSpace(Dimensions.marginSizeHorizontal * 0.83),
        PrimaryButton(
          title: Strings.signUp.tr,
          fontWeight: FontWeight.w500,
          fontSize: Dimensions.headingTextSize2 + 2,
          onPressed: () {
            controller.goToSignUpScreen();
          },
          buttonColor: Colors.transparent,
          buttonTextColor: CustomColor.primaryLightColor,
          borderWidth: 2,
          borderColor: CustomColor.primaryLightColor,
        ),
      ],
    );
  }
}
