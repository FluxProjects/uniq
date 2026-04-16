import 'package:uniq/backend/local_storage/local_storage.dart';
import 'package:uniq/backend/utils/custom_loading_api.dart';
import 'package:uniq/controller/navigation/bottom_navbar_controller.dart';
import 'package:uniq/controller/navigation/home/gym/gym_home_screen_controller.dart';
import 'package:uniq/utils/basic_screen_imports.dart';
import 'package:uniq/utils/service_icon_mapper.dart';
import 'package:uniq/widgets/others/custom_back_button.dart';
import 'package:uniq/widgets/others/gradient_background_widget.dart';
import 'package:uniq/widgets/navigation/bottom_navigation_menu.dart';
import 'package:uniq/widgets/appbar/custom_dashboard_home_appbar.dart';
import 'package:uniq/controller/navigation/profile/profile_screen_controller.dart';
import 'package:uniq/custom_assets/assets.gen.dart';
import 'package:uniq/widgets/others/custom_image_widget.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class GymHomeScreenMobile extends StatelessWidget {
  GymHomeScreenMobile({super.key});

  final controller = Get.put(GymHomeScreenController(), permanent: true);
  final profileController = Get.isRegistered<ProfileScreenController>()
      ? Get.find<ProfileScreenController>()
      : Get.put(ProfileScreenController(), permanent: true);
  final bottomNavBarController = Get.put(BottomNavBarController());

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (pop, value) async {
        controller.clearFilter();
        bottomNavBarController.selectedIndex.value = 0;
      },
      child: Scaffold(
        extendBody: true,
        extendBodyBehindAppBar: true,
        backgroundColor: CustomColor.blackColor,
        appBar: _homeAppBar(context),
        bottomNavigationBar: buildBottomNavigationMenu(
          context,
          bottomNavBarController,
        ),
        body: Obx(
          () =>
              controller.isLoading ||
                  controller.isServiceDataLoading ||
                  controller.isServiceLoading
              ? const CustomLoadingAPI()
              : _bodyWidget(context),
        ),
      ),
    );
  }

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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    CustomBackButton(
                      onTap: () {
                        controller.clearFilter();
                        bottomNavBarController.selectedIndex.value = 0;
                        Get.back();
                      },
                    ),
                    horizontalSpace(Dimensions.widthSize),
                    InkWell(
                      onTap: () {
                        // Open drawer or similar if needed, or just a logo
                      },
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
              opacity: .50,
              fontWeight: FontWeight.w600,
            ),
          ],
        ),
      ),
    );
  }

  Widget _bodyWidget(BuildContext context) {
    return GradientBackgroundWidget(
      child: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            controller.getGymListProcess();
            controller.getGymScheduleAndServiceProcess();
            controller.getGymServiceData();
          },
          child: ListView(
            padding: EdgeInsets.symmetric(
              horizontal: Dimensions.paddingSize * 0.8,
              vertical: Dimensions.paddingSize * 0.5,
            ),
            physics: const AlwaysScrollableScrollPhysics(),
            children: [
              TitleHeading2Widget(
                text: Strings.serviceItem.tr,
                fontWeight: FontWeight.bold,
                padding: EdgeInsets.only(
                  bottom: Dimensions.heightSize * 0.8,
                  top: Dimensions.heightSize * 0.3,
                ),
              ),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 1.2,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),
                itemCount: controller.serviceList.length,
                itemBuilder: (context, index) {
                  var item = controller.serviceList[index];
                  return GestureDetector(
                    onTap: () {
                      controller.filterGyms(item.title, item.id);
                    },
                    child: Container(
                      padding: EdgeInsets.all(Dimensions.paddingSize * 0.15),
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(
                          Dimensions.radius * 0.6,
                        ),
                        border: Border.all(
                          color: CustomColor.primaryLightColor.withOpacity(0.6),
                          width: 1.0,
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          FaIcon(
                            getServiceIcon(item.title),
                            size: 32.sp,
                            color: CustomColor.primaryLightColor,
                          ),
                          verticalSpace(Dimensions.heightSize * 0.4),
                          TitleHeading5Widget(
                            text: item.title,
                            fontWeight: FontWeight.w500,
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            fontSize: 13.sp,
                            color: CustomColor.primaryLightColor,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

