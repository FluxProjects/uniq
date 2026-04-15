import 'package:carousel_slider/carousel_slider.dart';

import '../../controller/profile/on_board_controller.dart';
import '../../model/onboard_model.dart';
import '../../utils/basic_screen_imports.dart';
import '../../../backend/utils/custom_loading_api.dart';

import '../../routes/routes.dart';

class OnBoardScreenMobile extends StatelessWidget {
  OnBoardScreenMobile({super.key});

  final controller = Get.put(OnBoardScreenController());

  @override
  Widget build(BuildContext context) {
    if (onBoardModePages.isEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Get.offAllNamed(Routes.welComeScreen);
      });
      return Scaffold(body: CustomLoadingAPI());
    }
    return Scaffold(
      backgroundColor: CustomColor.transparentColor,
      body: _bodyWidget(context),
    );
  }

  Stack _bodyWidget(BuildContext context) {
    return Stack(
      children: [
        Column(
          children: [
            Expanded(
              child: CarouselSlider.builder(
                itemCount: onBoardModePages.length,
                options: CarouselOptions(
                  height: MediaQuery.of(context).size.height,
                  viewportFraction: 1.0,
                  enableInfiniteScroll: false,
                  enlargeFactor: 0.0,
                  onPageChanged: (index, _) {
                    controller.selectedPageIndex.value = index;
                  },
                ),
                carouselController: controller.pageController,
                itemBuilder: (context, index, i) {
                  var data = onBoardModePages[index];
                  print("Image URL:::::: ${data.imagePath}");

                  return Container(
                    width: MediaQuery.of(context).size.width,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        fit: BoxFit.cover,
                        image: NetworkImage(data.imagePath),
                      ),
                    ),
                    child: Column(
                      children: [
                        verticalSpace(Dimensions.heightSize * 2),
                        const Spacer(),
                        TitleHeading1Widget(
                          padding: EdgeInsets.symmetric(
                            horizontal: Dimensions.paddingSize * 2.1,
                          ),
                          text: data.title,
                          textAlign: TextAlign.center,
                          fontSize: Dimensions.headingTextSize2 + 2,
                          fontWeight: FontWeight.bold,
                        ),
                        verticalSpace(Dimensions.heightSize * 1.1),
                        TitleHeading4Widget(
                          padding: EdgeInsets.symmetric(
                            horizontal: Dimensions.paddingSize * 1.4,
                          ),
                          text: data.subTitle,
                          opacity: .70,
                          textAlign: TextAlign.center,
                          fontSize: Dimensions.headingTextSize5,
                          fontWeight: FontWeight.normal,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
        Positioned(
          bottom: Dimensions.heightSize * 8,
          right: Dimensions.widthSize,
          child: controller.buttonWidget(context, controller),
        ),
        Positioned(
          bottom: Dimensions.heightSize * 6,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: Dimensions.paddingSize * 1.5,
              vertical: Dimensions.paddingSize * 1.5,
            ),
            child: Row(
              mainAxisAlignment: mainSpaceBet,
              children: [
                Obx(
                  () => Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      onBoardModePages.length,
                      (index) => AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: EdgeInsets.only(
                          right: Dimensions.marginSizeHorizontal,
                        ),
                        height: index == controller.selectedPageIndex.value
                            ? Dimensions.heightSize * 1.5
                            : Dimensions.heightSize * .70,
                        width: index == controller.selectedPageIndex.value
                            ? Dimensions.widthSize * .50
                            : Dimensions.widthSize * .75,
                        decoration: BoxDecoration(
                          color: index <= controller.selectedPageIndex.value
                              ? CustomColor.primaryLightColor
                              : CustomColor.whiteColor,
                          borderRadius:
                              index == controller.selectedPageIndex.value
                              ? BorderRadius.zero
                              : BorderRadius.circular(Dimensions.radius),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        Positioned(
          top: Dimensions.heightSize * 1.5,
          right: Dimensions.widthSize * 0.75,
          child: Padding(
            padding: EdgeInsets.only(
              top: Dimensions.paddingSize,
              right: Dimensions.paddingSize,
            ),
            child: Row(
              mainAxisAlignment: mainEnd,
              children: [controller.skipButtonWidget()],
            ),
          ),
        ),
      ],
    );
  }
}
