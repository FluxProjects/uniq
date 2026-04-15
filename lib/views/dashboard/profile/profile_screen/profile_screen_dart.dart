import '/backend/utils/custom_loading_api.dart';
import '../../../../controller/navigation/bottom_navbar_controller.dart';
import '../../../../controller/navigation/profile/profile_screen_controller.dart';
import '../../../../utils/basic_screen_imports.dart';
import '../../../../widgets/others/custom_image_widget.dart';
import '../../../../widgets/others/gradient_background_widget.dart';
import '../../../../routes/routes.dart';
import '../../../../language/language_controller.dart';

class ProfileScreenMobile extends StatelessWidget {
  final controller = Get.isRegistered<ProfileScreenController>()
      ? Get.find<ProfileScreenController>()
      : Get.put(ProfileScreenController(), permanent: true);

  ProfileScreenMobile({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (pop, value) async {
        btmController.selectedIndex.value = 0;
      },
      child: Scaffold(
        extendBodyBehindAppBar: true,
        backgroundColor: Colors.transparent,
        body: Obx(
          () => controller.isLoading
              ? const CustomLoadingAPI()
              : _bodyWidget(context),
        ),
      ),
    );
  }

  GradientBackgroundWidget _bodyWidget(BuildContext context) {
    return GradientBackgroundWidget(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSize * .75),
        child: Column(
          children: [
            Expanded(
              child: ListView(
                physics: const BouncingScrollPhysics(),
                children: [
                  _profilePictureWidget(context),
                  _profileNameWidget(context),
                  verticalSpace(Dimensions.heightSize * 1.5),
                  _buildMenuItem(
                    context,
                    label: Strings.editProfile.tr,
                    iconData: Icons.person_outline,
                    onTap: () => controller.goToEditProfileScreen(),
                  ),
                  _buildMenuItem(
                    context,
                    label: Strings.changePassword.tr,
                    iconData: Icons.lock_outline,
                    onTap: () => controller.goToChangePasswordScreen(),
                  ),
                  _buildMenuItem(
                    context,
                    label: 'AI Beauty Tools',
                    iconData: Icons.face_retouching_natural,
                    onTap: () => Get.toNamed(Routes.aiBeautyToolsScreen),
                  ),
                  _buildMenuItem(
                    context,
                    label: Strings.helpSupport.tr,
                    iconData: Icons.help_outline,
                    onTap: () => Get.toNamed(Routes.helpSupportScreen),
                  ),
                  _buildMenuItem(
                    context,
                    label: Strings.signOut.tr,
                    iconData: Icons.logout_outlined,
                    onTap: () => _exitDialog(context),
                    isLast: true,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  //profile picture
  Widget _profilePictureWidget(BuildContext context) {
    var imagePath =
        "${controller.profileInfoModel.data.imagePaths.baseUrl}/${controller.profileInfoModel.data.imagePaths.pathLocation}";
    var image = "$imagePath/${controller.profileInfoModel.data.userInfo.image}";
    var defaultImage =
        "${controller.profileInfoModel.data.imagePaths.baseUrl}/${controller.profileInfoModel.data.imagePaths.defaultImage}";

    return Center(
      child: Container(
        margin: EdgeInsets.only(top: MediaQuery.of(context).size.height * .05),
        height: MediaQuery.of(context).size.height * .16,
        width: MediaQuery.of(context).size.height * .16,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(Dimensions.radius * 1.5),
          border: Border.all(
            color: CustomColor.primaryLightColor.withOpacity(0.4),
            width: 1.5,
          ),
          color: CustomColor.primaryLightColor.withOpacity(0.05),
          image: DecorationImage(
            image:
                controller.profileInfoModel.data.imagePaths.baseUrl.isNotEmpty
                ? NetworkImage(
                        controller.profileInfoModel.data.userInfo.image == ''
                            ? defaultImage
                            : image,
                      )
                      as ImageProvider
                : const AssetImage(
                    'assets/images/default_profile.png',
                  ), // Fallback
            fit: BoxFit.cover,
            alignment: Alignment.topCenter,
          ),
        ),
      ),
    );
  }

  //user profile name
  Center _profileNameWidget(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: Dimensions.paddingSize * .5),
        child: Column(
          children: [
            TitleHeading1Widget(
              text:
                  "${controller.profileInfoModel.data.userInfo.firstname} ${controller.profileInfoModel.data.userInfo.lastname}",
              color: CustomColor.primaryLightColor,
              fontWeight: FontWeight.bold,
            ),
            if (controller.profileInfoModel.data.userInfo.username.isNotEmpty)
              TitleHeading4Widget(
                text: "@${controller.profileInfoModel.data.userInfo.username}",
                color: CustomColor.whiteColor.withOpacity(0.6),
                fontSize: Dimensions.headingTextSize4 * 0.8,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuItem(
    BuildContext context, {
    required String label,
    String? iconPath,
    IconData? iconData,
    required VoidCallback onTap,
    bool isLast = false,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: Dimensions.marginSizeVertical * 0.4),
      decoration: BoxDecoration(
        color: CustomColor.primaryLightColor.withOpacity(0.05),
        borderRadius: BorderRadius.circular(Dimensions.radius),
        border: Border.all(
          color: CustomColor.primaryLightColor.withOpacity(0.15),
          width: 1.0,
        ),
      ),
      child: ListTile(
        onTap: onTap,
        contentPadding: EdgeInsets.symmetric(
          horizontal: Dimensions.paddingSize * 0.6,
          vertical: Dimensions.paddingSize * 0.1,
        ),
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: CustomColor.primaryLightColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(Dimensions.radius * 0.8),
            border: Border.all(
              color: CustomColor.primaryLightColor.withOpacity(0.2),
              width: 1,
            ),
          ),
          child: iconPath != null
              ? CustomImageWidget(
                  path: iconPath,
                  height: Dimensions.heightSize * 2.2,
                  color: CustomColor.primaryLightColor,
                )
              : Icon(
                  iconData,
                  color: CustomColor.primaryLightColor,
                  size: Dimensions.heightSize * 2.2,
                ),
        ),
        title: TitleHeading3Widget(
          text: label,
          color: CustomColor.whiteColor.withOpacity(0.9),
          fontWeight: FontWeight.w500,
        ),
        trailing: Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: CustomColor.primaryLightColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(Dimensions.radius * 0.6),
            border: Border.all(
              color: CustomColor.primaryLightColor.withOpacity(0.2),
              width: 1,
            ),
          ),
          child: Icon(
            Icons.arrow_forward_ios,
            color: CustomColor.primaryLightColor,
            size: Dimensions.heightSize * 1.3,
          ),
        ),
      ),
    );
  }

  void _exitDialog(BuildContext context) {
    final langController = Get.find<LanguageController>();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: CustomColor.blackColor,
        title: Text(
          langController.getTranslation(Strings.signOut),
          style: TextStyle(color: CustomColor.primaryLightColor),
        ),
        content: Text(
          langController.getTranslation(Strings.logMessage),
          style: TextStyle(color: CustomColor.whiteColor),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text(
              langController.getTranslation(Strings.cancel),
              style: TextStyle(color: CustomColor.primaryLightColor),
            ),
          ),
          TextButton(
            onPressed: () {
              controller.signOutProcess();
            },
            child: Text(
              langController.getTranslation(Strings.okay),
              style: TextStyle(color: CustomColor.redColor),
            ),
          ),
        ],
      ),
    );
  }
}
