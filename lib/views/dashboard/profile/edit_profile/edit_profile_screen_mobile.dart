import 'dart:io';

import 'package:country_code_picker/country_code_picker.dart';
import 'package:image_picker/image_picker.dart';

import '/backend/utils/custom_loading_api.dart';
import '../../../../controller/basic_settings/basic_settings_controller.dart';
import '../../../../controller/navigation/profile/profile_screen_controller.dart';
import '../../../../language/language_controller.dart';
import '../../../../utils/basic_screen_imports.dart';
import '../../../../widgets/others/custom_back_button.dart';
import '../../../../widgets/others/gradient_background_widget.dart';

class EditProfileScreenMobile extends StatefulWidget {
  const EditProfileScreenMobile({super.key});

  @override
  State<EditProfileScreenMobile> createState() =>
      _EditProfileScreenMobileState();
}

class _EditProfileScreenMobileState extends State<EditProfileScreenMobile> {
  late final ProfileScreenController controller;
  late final BasicSettingsController basicSettingController;

  @override
  void initState() {
    super.initState();
    controller = Get.isRegistered<ProfileScreenController>()
        ? Get.find<ProfileScreenController>()
        : Get.put(ProfileScreenController(), permanent: true);
    basicSettingController = Get.isRegistered<BasicSettingsController>()
        ? Get.find<BasicSettingsController>()
        : Get.put(BasicSettingsController(), permanent: true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustomColor.blackColor,
      extendBodyBehindAppBar: true,
      body: Obx(
        () => controller.isLoading
            ? const CustomLoadingAPI()
            : _bodyWidget(context),
      ),
      appBar: PrimaryAppBar(
        appBar: AppBar(),
        title: TitleHeading2Widget(
          text: Strings.editProfile.tr,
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
        action: [],
        appbarColor: CustomColor.transparentColor,
        centerTitle: false,
      ),
    );
  }

  GradientBackgroundWidget _bodyWidget(BuildContext context) {
    return GradientBackgroundWidget(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSize),
        child: ListView(
          physics: const BouncingScrollPhysics(),
          children: [
            _profilePictureWidget(context),
            _editProfileInputWidget(context),
            _saveChangesButton(context),
            verticalSpace(Dimensions.heightSize),
            _deleteAccountButton(context),
            verticalSpace(Dimensions.heightSize * 2.33),
          ],
        ),
      ),
    );
  }

  Center _profilePictureWidget(BuildContext context) {
    var imagePath =
        "${controller.profileInfoModel.data.imagePaths.baseUrl}/${controller.profileInfoModel.data.imagePaths.pathLocation}";
    var image = "$imagePath/${controller.profileInfoModel.data.userInfo.image}";
    var defaultImage =
        "${controller.profileInfoModel.data.imagePaths.baseUrl}/${controller.profileInfoModel.data.imagePaths.defaultImage}";

    return Center(
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(Dimensions.radius * 1.5),
          color: CustomColor.blackColor.withValues(alpha: 0.60),
          image: DecorationImage(
            image: pickedFile == null
                ? NetworkImage(
                    controller.profileInfoModel.data.userInfo.image == ''
                        ? defaultImage
                        : image,
                  )
                : FileImage(pickedFile!) as ImageProvider,
            fit: BoxFit.cover,
            alignment: Alignment.topCenter,
          ),
          border: Border.all(
            color: CustomColor.primaryLightColor.withOpacity(0.4),
            width: 1.5,
          ),
        ),
        height: MediaQuery.of(context).size.height * .202,
        width: MediaQuery.sizeOf(context).width * 0.3888,
        child: InkWell(
          onTap: () {
            _openImageSourceOptions(context, imageController);
          },
          child: Center(
            child: CircleAvatar(
              backgroundColor: Get.isDarkMode
                  ? CustomColor.blackColor.withValues(alpha: .3)
                  : CustomColor.whiteColor.withValues(alpha: .3),
              radius: Dimensions.radius,
              child: Icon(
                Icons.camera_alt,
                size: Dimensions.heightSize * 1.85,
                color: Get.isDarkMode
                    ? CustomColor.blackColor
                    : CustomColor.whiteColor,
              ),
            ),
          ),
        ),
      ),
    );
  }

  //edit profile
  Form _editProfileInputWidget(BuildContext context) {
    return Form(
      child: Column(
        children: [
          verticalSpace(Dimensions.heightSize * 2.5),
          //name
          Row(
            children: [
              Expanded(child: _nameInputFieldWidget(context)),
              horizontalSpace(Dimensions.widthSize),
              Expanded(
                child: _lastNameInputFieldWidget(
                  context,
                  Strings.lastName.tr,
                  controller.lastNameController,
                ),
              ),
            ],
          ),

          Row(
            children: [
              Expanded(child: _countryPickerWidget(context)),
              horizontalSpace(Dimensions.widthSize),
              Expanded(
                child: _phoneNumberFieldWidget(
                  context,
                  Strings.mobile.tr,
                  controller.userPhoneNoInputController,
                ),
              ),
            ],
          ),
          _lastNameInputFieldWidget(
            context,
            Strings.address.tr,
            controller.addressController,
          ),

          _lastNameInputFieldWidget(
            context,
            Strings.city.tr,
            controller.cityController,
          ),

          _emailInputFieldWidget(context),
          verticalSpace(Dimensions.heightSize * 1.5),
        ],
      ),
    );
    //phone number
  }

  //button widget for change profile edit changes
  Obx _saveChangesButton(BuildContext context) {
    return Obx(
      () => controller.isUpdateLoading
          ? const CustomLoadingAPI()
          : PrimaryButton(
              title: Strings.saveChanges.tr,
              onPressed: () {
                if (imageController.isImagePathSet.value) {
                  controller.profileUpdateWithImageProcess(
                    imageController.imagePath,
                  );
                } else {
                  controller.profileUpdateWithOutImageProcess();
                }
              },
              borderColor: CustomColor.primaryLightColor,
              buttonColor: CustomColor.primaryLightColor,
            ),
    );
  }

  Widget _deleteAccountButton(BuildContext context) {
    return Center(
      child: InkWell(
        onTap: () {
          _openDialogueForDeleteAccount(context);
        },
        child: Padding(
          padding: EdgeInsets.all(8.0),
          child: Text(
            'Delete Account',
            style: TextStyle(
              color: CustomColor.redColor,
              fontSize: Dimensions.headingTextSize3,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  //image upload  widget
  void _openImageSourceOptions(BuildContext context, controller) {
    showGeneralDialog(
      barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
      barrierDismissible: true,
      barrierColor: Colors.black.withValues(alpha: 0.6),
      transitionDuration: const Duration(milliseconds: 700),
      context: context,
      pageBuilder: (_, _, _) {
        return Material(
          type: MaterialType.transparency,
          child: Align(
            alignment: Alignment.center,
            child: Container(
              height: Dimensions.heightSize * 13,
              width: Dimensions.widthSize * 25,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(Dimensions.radius),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GestureDetector(
                        child: Icon(
                          Icons.camera_alt,
                          size: Dimensions.heightSize * 3.5,
                          color: CustomColor.primaryLightColor,
                        ),
                        onTap: () {
                          takePhoto(ImageSource.camera);
                          Navigator.of(context).pop();
                        },
                      ),
                      Text(
                        Get.find<LanguageController>().getTranslation(
                          Strings.fromCamera,
                        ),
                        style: TextStyle(
                          color: Get.isDarkMode
                              ? CustomColor.whiteColor
                              : CustomColor.blackColor,
                          fontSize: Dimensions.headingTextSize4,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GestureDetector(
                        child: Icon(
                          Icons.photo,
                          size: Dimensions.heightSize * 3.5,
                          color: CustomColor.primaryLightColor,
                        ),
                        onTap: () {
                          takePhoto(ImageSource.gallery);
                          Navigator.of(context).pop();
                        },
                      ),
                      Text(
                        Get.find<LanguageController>().getTranslation(
                          Strings.fromGallery,
                        ),
                        style: TextStyle(
                          color: Get.isDarkMode
                              ? CustomColor.whiteColor
                              : CustomColor.blackColor,
                          fontSize: Dimensions.headingTextSize4,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
      transitionBuilder: (_, anim, _, child) {
        return SlideTransition(
          position: Tween(
            begin: const Offset(0, 1),
            end: const Offset(0, 0),
          ).animate(anim),
          child: child,
        );
      },
    );
  }

  Future<void> takePhoto(ImageSource source) async {
    final pickedImage = await imagePicker.pickImage(
      source: source,
      imageQuality: 100,
    );

    pickedFile = File(pickedImage!.path);
    imageController.setImagePath(pickedFile!.path);
    setState(() {});
  }

  Widget _nameInputFieldWidget(BuildContext context) {
    return PrimaryTextInputWidget(
      hintText: Strings.name.tr,
      controller: controller.firstNameController,
      borderColor: Get.isDarkMode
          ? CustomColor.secondaryDarkColor
          : CustomColor.secondaryLightColor,
      color: Get.isDarkMode
          ? CustomColor.secondaryDarkColor
          : CustomColor.secondaryLightColor,
    ).paddingOnly(bottom: Dimensions.heightSize);
  }

  Widget _emailInputFieldWidget(BuildContext context) {
    return PrimaryTextInputWidget(
      hintText: Strings.email.tr,
      keyboardType: TextInputType.emailAddress,
      readOnly: true,
      controller: controller.userEmailController,
      borderColor: Get.isDarkMode
          ? CustomColor.secondaryDarkColor
          : CustomColor.secondaryLightColor,
      color: Get.isDarkMode
          ? CustomColor.secondaryDarkColor
          : CustomColor.secondaryLightColor,
    ).paddingOnly(bottom: Dimensions.heightSize);
  }

  Padding _countryPickerWidget(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: Dimensions.heightSize),
      child: Container(
        height: Dimensions.inputBoxHeight * .7625,
        decoration: BoxDecoration(
          color: Get.isDarkMode
              ? CustomColor.secondaryDarkColor
              : CustomColor.secondaryLightColor,
          borderRadius: BorderRadius.circular(Dimensions.radius),
        ),
        child: Row(
          children: [
            Expanded(
              child: Obx(
                () =>
                    basicSettingController.isLoading ||
                        basicSettingController.isCountryLoading
                    ? Container()
                    : CountryCodePicker(
                        initialSelection: controller.countryController.text,
                        showFlag: false,
                        showOnlyCountryWhenClosed: true,
                        backgroundColor: CustomColor.primaryLightColor,
                        showCountryOnly: true,
                        padding: EdgeInsets.zero,
                        countryList: basicSettingController.jsonList,
                        onChanged: (val) {
                          controller.countryController.text = val.name!;
                        },
                        dialogBackgroundColor: CustomColor.primaryLightColor,
                        showFlagDialog: false,
                        showDropDownButton: false,
                        textStyle: TextStyle(
                          color: Get.isDarkMode
                              ? CustomColor.primaryDarkTextColor.withValues(
                                  alpha: .20,
                                )
                              : CustomColor.primaryLightColor,
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _lastNameInputFieldWidget(
    BuildContext context,
    String hintText,
    TextEditingController controller,
  ) {
    return PrimaryTextInputWidget(
      hintText: hintText,
      controller: controller,
      borderColor: Get.isDarkMode
          ? CustomColor.secondaryDarkColor
          : CustomColor.secondaryLightColor,
      color: Get.isDarkMode
          ? CustomColor.secondaryDarkColor
          : CustomColor.secondaryLightColor,
    ).paddingOnly(bottom: Dimensions.heightSize);
  }

  Widget _phoneNumberFieldWidget(
    BuildContext context,
    String hintText,
    TextEditingController controller,
  ) {
    return PrimaryTextInputWidget(
      hintText: hintText,
      keyboardType: const TextInputType.numberWithOptions(),
      controller: controller,
      borderColor: Get.isDarkMode
          ? CustomColor.secondaryDarkColor
          : CustomColor.secondaryLightColor,
      color: Get.isDarkMode
          ? CustomColor.secondaryDarkColor
          : CustomColor.secondaryLightColor,
    ).paddingOnly(bottom: Dimensions.heightSize);
  }

  void _openDialogueForDeleteAccount(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: CustomColor.blackColor,
        title: Text(
          'Delete Account',
          style: TextStyle(color: CustomColor.primaryLightColor),
        ),
        content: Text(
          'Are you sure you want to delete your account? This action cannot be undone.',
          style: TextStyle(color: CustomColor.whiteColor),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text(
              Strings.cancel.tr,
              style: TextStyle(color: CustomColor.primaryLightColor),
            ),
          ),
          TextButton(
            onPressed: () {
              controller.deleteAccountProcess();
              Get.back();
            },
            child: Text(
              Strings.okay.tr,
              style: TextStyle(color: CustomColor.redColor),
            ),
          ),
        ],
      ),
    );
  }
}

File? pickedFile;
ImagePicker imagePicker = ImagePicker();

final imageController = Get.put(InputImageController());

class InputImageController extends GetxController {
  var isImagePathSet = false.obs;
  var imagePath = "".obs;

  void setImagePath(String path) {
    imagePath.value = path;
    isImagePathSet.value = true;
  }
}
