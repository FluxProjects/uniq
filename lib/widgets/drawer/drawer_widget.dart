import '../../backend/local_storage/local_storage.dart';
import '../../controller/navigation/history/custom_drawer_controller.dart';
import '../../custom_assets/assets.gen.dart';
import '../../routes/routes.dart';
import '../../utils/basic_screen_imports.dart';
import '../navigation/drawer_items.dart';
import '../navigation/drawer_items_language.dart';
import '/backend/services/api_endpoint.dart';
import '/controller/auth/sign_in/logout_controller.dart';
import '/widgets/diglog_helper.dart';

class DrawerWidget extends StatelessWidget {
  DrawerWidget({super.key});

  final controller = Get.put(CustomDrawerController());
  final logOutController = Get.put(LogOutController());

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Drawer(
        surfaceTintColor: Colors.white,
        width: MediaQuery.sizeOf(context).width * 0.9,
        backgroundColor: Get.isDarkMode
            ? CustomColor.blackColor
            : CustomColor.drawerColor,
        child: Container(
          color: Get.isDarkMode
              ? CustomColor.blackColor
              : CustomColor.drawerColor,
          child: Column(
            children: [
              _profilePicture(context),
              Expanded(
                child: SingleChildScrollView(
                  child: _drawerItemListWidget(context),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Container _profilePicture(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Get.isDarkMode
            ? CustomColor.blackColor
            : CustomColor.drawerColor,
      ),
      constraints: BoxConstraints(
        minHeight: MediaQuery.of(context).size.height * .225,
      ),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(top: Dimensions.paddingSize * 2.5),
            child: Center(
              child: Container(
                decoration: BoxDecoration(
                  image: LocalStorage.getLogoImage().isNotEmpty
                      ? DecorationImage(
                          image: NetworkImage(LocalStorage.getLogoImage()),
                          onError: (exception, stackTrace) {
                            debugPrint("Error loading drawer logo: $exception");
                          },
                        )
                      : null,
                ),
                height: MediaQuery.of(context).size.height * .06,
              ),
            ),
          ),
          verticalSpace(Dimensions.heightSize),
          TitleHeading5Widget(
            text: Strings.slogan.tr,
            color: CustomColor.primaryLightColor,
          ),
        ],
      ),
    );
  }

  Widget _drawerItemListWidget(BuildContext context) {
    return Column(
      children: [
        verticalSpace(Dimensions.heightSize * 2),
        DrawerItems(
          text: Strings.aboutUs,
          iconPath: Assets.icon.aboutUs2.tr,
          onTap: () {
            Get.toNamed(
              Routes.webViewScreen,
              arguments: [
                Strings.aboutUs.tr,
                "${ApiEndpoint.mainDomain}/about",
              ],
            );
          },
        ),
        DrawerItems(
          text: Strings.contactUs,
          iconPath: Assets.icon.contactUs.tr,
          onTap: () {
            Get.toNamed(
              Routes.webViewScreen,
              arguments: [
                Strings.contactUs.tr,
                "${ApiEndpoint.mainDomain}/contact",
              ],
            );
          },
        ),
        DrawerItems(
          text: Strings.termsAndPolicies.tr,
          iconPath: Assets.icon.terms.tr,
          onTap: () {
            Get.toNamed(
              Routes.webViewScreen,
              arguments: [
                Strings.privacyAndPolicy.tr,
                "${ApiEndpoint.mainDomain}/link/privacy-policy",
              ],
            );
          },
        ),
        DrawerItemsLanguage(
          text: Strings.selectLanguage,
          iconPath: Assets.icon.calender,
          onTap: () {},
        ),
        DrawerItems(
          text: Strings.signOut.tr,
          iconPath: Assets.icon.signOut,
          onTap: () {
            DialogHelper.show(
              context: context,
              title: Strings.signOut,
              subTitle: Strings.logMessage.tr,
              actionText: Strings.signOut,
              action: () {
                logOutController.logOutProcess().then(
                  (value) => LocalStorage.signOut(),
                );
              },
            );
          },
        ),
      ],
    ).paddingOnly(left: Dimensions.widthSize * 1.3);
  }
}
