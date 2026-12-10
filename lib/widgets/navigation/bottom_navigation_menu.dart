import '../../custom_assets/assets.gen.dart';
import '../../routes/routes.dart';
import '../../utils/basic_screen_imports.dart';
import '../others/custom_image_widget.dart';

Container buildBottomNavigationMenu(
  BuildContext context,
  bottomNavBarController,
) {
  final Color barColor = Get.isDarkMode
      ? CustomColor.secondaryDarkColor
      : CustomColor.gradientBlackColor;
  final double barHeight = (MediaQuery.of(context).size.height * .08)
      .clamp(56.0, 80.0);

  return Container(
    width: MediaQuery.of(context).size.width,
    decoration: BoxDecoration(
      color: barColor,
      border: Border(
        top: BorderSide(
          color: CustomColor.primaryLightColor.withOpacity(0.3),
          width: 1,
        ),
      ),
    ),
    child: SafeArea(
      top: false,
      child: Material(
        color: Colors.transparent,
        child: SizedBox(
          height: barHeight,
          child: Row(
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: crossCenter,
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              bottomItemWidget(
                Assets.icon.home,
                Strings.home.tr,
                bottomNavBarController,
                0,
              ),
              bottomItemWidget(
                Assets.icon.searchSolid,
                Strings.find.tr,
                bottomNavBarController,
                1,
              ),
              bottomItemWidget(
                Assets.icon.schedule,
                'Bookings',
                bottomNavBarController,
                2,
              ),
              bottomItemWidget(
                Assets.icon.profile,
                Strings.profile.tr,
                bottomNavBarController,
                3,
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

Expanded bottomItemWidget(String icon, label, bottomNavBarController, page) {
  return Expanded(
    child: InkWell(
      onTap: () {
        bottomNavBarController.selectedIndex.value = page;
        if (Get.currentRoute != Routes.bottomNavigationBar) {
          Get.offAllNamed(Routes.bottomNavigationBar, arguments: page);
        }
      },
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: Dimensions.paddingSize * .05,
          horizontal: Dimensions.paddingSize * .06,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: mainCenter,
          crossAxisAlignment: crossCenter,
          children: [
            //here designing the widget and passing icon receiving in bottom app bar
            CustomImageWidget(
              path: icon,
              color:
                  (bottomNavBarController.selectedIndex.value == page ||
                      (page == 0 &&
                          bottomNavBarController.selectedIndex.value == 4))
                  ? CustomColor.primaryLightColor
                  : CustomColor.whiteColor,
            ),
            verticalSpace(Dimensions.heightSize * 0.15),
            //here designing the widget and passing icon label receiving in bottom app bar
            Flexible(
              child: CustomTitleHeadingWidget(
                text: label,
                maxLines: 1,
                textOverflow: TextOverflow.ellipsis,
                style: Get.isDarkMode
                    ? CustomStyle.darkHeading5TextStyle.copyWith(
                        color:
                            (bottomNavBarController.selectedIndex.value ==
                                    page ||
                                (page == 0 &&
                                    bottomNavBarController
                                            .selectedIndex
                                            .value ==
                                        4))
                            ? CustomColor.primaryLightColor
                            : CustomColor.whiteColor,
                      )
                    : CustomStyle.lightHeading5TextStyle.copyWith(
                        color:
                            (bottomNavBarController.selectedIndex.value ==
                                    page ||
                                (page == 0 &&
                                    bottomNavBarController
                                            .selectedIndex
                                            .value ==
                                        4))
                            ? CustomColor.primaryLightColor
                            : CustomColor.whiteColor,
                        fontSize: Dimensions.headingTextSize6,
                        fontWeight: FontWeight.bold,
                      ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
