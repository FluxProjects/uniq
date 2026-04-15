import '/controller/navigation/profile/profile_screen_controller.dart';
import '/widgets/drawer/drawer_widget.dart';
import '../../backend/local_storage/local_storage.dart';
import '../../controller/navigation/bottom_navbar_controller.dart';
import '../../controller/navigation/home/home_screen_controller.dart';
import '../../custom_assets/assets.gen.dart';
import '../../utils/basic_screen_imports.dart';
import '../../widgets/appbar/custom_dashboard_home_appbar.dart';
import '../../widgets/navigation/bottom_navigation_menu.dart';
import '../../widgets/others/custom_image_widget.dart';

class BottomNavBar extends StatelessWidget {
  BottomNavBar({super.key});

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  final controller = Get.isRegistered<HomeScreenController>()
      ? Get.find<HomeScreenController>()
      : Get.put(HomeScreenController(), permanent: true);
  final profileController = Get.isRegistered<ProfileScreenController>()
      ? Get.find<ProfileScreenController>()
      : Get.put(ProfileScreenController(), permanent: true);

  @override
  Widget build(BuildContext context) {
    final BottomNavBarController bottomNavBarController = Get.put(
      BottomNavBarController(),
      permanent: true,
    );
    return Obx(
      () => Scaffold(
        key: _scaffoldKey,
        drawer:
            _isHomeAppBarSelected(bottomNavBarController.selectedIndex.value)
            ? DrawerWidget()
            : null,
        extendBody: true,
        extendBodyBehindAppBar: true,
        // primary: true,
        backgroundColor: CustomColor.blackColor,
        appBar: bottomNavBarController.selectedIndex.value == 4
            ? _homeAppBar(context)
            : null,
        bottomNavigationBar: bottomNavBarController.selectedIndex.value == 0
            ? null
            : buildBottomNavigationMenu(context, bottomNavBarController),
        body: bottomNavBarController
            .getPage(bottomNavBarController.selectedIndex.value),
      ),
    );
  }

  bool _isHomeAppBarSelected(int selectedIndex) {
    return selectedIndex == 0;
  }

  //custom appbar for home screen
  CustomDashboardHomeAppBar _homeAppBar(BuildContext context) {
    return CustomDashboardHomeAppBar(
      appBarHeight: MediaQuery.of(context).size.height * .25,
      backgroundImage: Assets.background.dashboardTop.path,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: Dimensions.paddingSize,
          vertical: Dimensions.paddingSize * .70,
        ),
        child: Column(
          crossAxisAlignment: crossStart,
          children: [
            Row(
              crossAxisAlignment: crossCenter,
              mainAxisAlignment: mainSpaceBet,
              children: [
                Column(
                  mainAxisAlignment: mainStart,
                  crossAxisAlignment: crossStart,
                  children: [
                    InkWell(
                      onTap: () => _scaffoldKey.currentState!.openDrawer(),
                      child: Container(
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: NetworkImage(LocalStorage.getLogoImage()),
                          ),
                        ),
                        height: MediaQuery.of(context).size.height * .07,
                        width: MediaQuery.of(context).size.width * .2,
                      ),
                    ),
                    TitleHeading5Widget(
                      text: Strings.slogan.tr,
                      fontSize: Dimensions.headingTextSize6 * .75,
                      color: CustomColor.primaryLightColor,
                    ),
                  ],
                ),
                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        controller.goToNotificationScreen();
                      },
                      child: CustomImageWidget(path: Assets.icon.notification),
                    ),
                    horizontalSpace(Dimensions.widthSize * 1.5),
                  ],
                ),
              ],
            ),
            verticalSpace(Dimensions.heightSize * 1.2),
            Obx(
              () => profileController.isLoading
                  ? TitleHeading2Widget(
                      text: "",
                      color: CustomColor.primaryLightColor,
                    )
                  : TitleHeading2Widget(
                      text:
                          "${profileController.profileInfoModel.data.userInfo.firstname} ${profileController.profileInfoModel.data.userInfo.lastname}",
                      color: CustomColor.primaryLightColor,
                    ),
            ),
            const TitleHeading5Widget(
              text: Strings.homeAppbarWelcomeText,
              opacity: .70,
              fontWeight: FontWeight.w400,
              color: CustomColor.whiteColor,
            ),
          ],
        ),
      ),
    );
  }
}
