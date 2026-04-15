import 'package:carousel_slider/carousel_controller.dart';

import '/utils/basic_screen_imports.dart';
import '../../backend/local_storage/local_storage.dart';
import '../../model/onboard_model.dart';
import '../../routes/routes.dart';

class OnBoardScreenController extends GetxController {
  @override
  void onClose() {
    Get.delete<OnBoardScreenController>();
    super.onClose();
  }

  var selectedPageIndex = 0.obs;
  var pageController = CarouselSliderController();

  bool get isLastPage =>
      onBoardModePages.isEmpty ||
      selectedPageIndex.value == onBoardModePages.length - 1;

  bool get isFirstPage => selectedPageIndex.value == 0;

  bool get isSecondPage => selectedPageIndex.value == 1;

  bool get isThirdPage => selectedPageIndex.value == 2;

  //if it's not last page then go to next page
  void nextPage() {
    if (isLastPage) {
    } else {
      pageController.nextPage(duration: 300.milliseconds, curve: Curves.ease);
    }
  }

  void backPage() {
    pageController.previousPage(duration: 300.milliseconds, curve: Curves.ease);
  }

  // navigate to the welcome screen
  void pageNavigate() {
    LocalStorage.saveOnboardDoneOrNot(isOnBoardDone: true);
    Get.toNamed(Routes.welComeScreen);
  }

  //depend on screen show skip button
  Widget skipButtonWidget() {
    return GestureDetector(
      onTap: () {
        Get.toNamed(Routes.welComeScreen);
        LocalStorage.saveOnboardDoneOrNot(isOnBoardDone: true);
      },
      child: Obx(
        () => CustomTitleHeadingWidget(
          text: isLastPage ? "" : Strings.skip,
          style: Get.isDarkMode
              ? CustomStyle.darkHeading4TextStyle.copyWith(
                  fontWeight: FontWeight.bold,
                )
              : CustomStyle.lightHeading4TextStyle.copyWith(
                  fontWeight: FontWeight.bold,
                ),
        ),
      ),
    );
  }

  InkWell buttonWidget(BuildContext context, controller) {
    return InkWell(
      onTap: () {
        isFirstPage || isSecondPage || isThirdPage
            ? nextPage()
            : pageNavigate();
        if (isThirdPage) {
          LocalStorage.saveOnboardDoneOrNot(isOnBoardDone: true);
        }
      },
      child: Container(
        height: 55,
        width: 55,
        decoration: BoxDecoration(
          color: CustomColor.primaryLightColor,
          shape: BoxShape.circle,
        ),
        child: Center(
          child: Icon(
            Icons.arrow_forward,
            color: CustomColor.whiteColor,
            size: 28,
          ),
        ),
      ),
    );
  }
}
