import '../../../backend/local_storage/local_storage.dart';
import '../../../backend/model/common/common_success_model.dart';
import '../../../backend/model/profile/profile_info_model.dart';
import '../../../backend/services/api_services.dart';
import '../../../backend/services/profile/profile_api_services.dart';
import '../../../routes/routes.dart';
import '../../../utils/basic_screen_imports.dart';

class ProfileScreenController extends GetxController {
  final userFullName = TextEditingController();
  final userEmailController = TextEditingController();
  final userPhoneNoInputController = TextEditingController();
  final userCountryCodeController = TextEditingController();
  final bioController = TextEditingController();
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final zipCodeController = TextEditingController();
  final cityController = TextEditingController();
  final addressController = TextEditingController();
  final sateController = TextEditingController();
  final countryController = TextEditingController();
  final selectCountry = TextEditingController();

  void goToChangePasswordScreen() {
    Get.toNamed(Routes.changePasswordScreen);
  }

  void goToEditProfileScreen() {
    Get.toNamed(Routes.editProfileScreen);
  }

  @override
  void onClose() {
    userFullName.dispose();
    userEmailController.dispose();
    userPhoneNoInputController.dispose();
    userCountryCodeController.dispose();
    bioController.dispose();
    firstNameController.dispose();
    lastNameController.dispose();
    zipCodeController.dispose();
    cityController.dispose();
    addressController.dispose();
    sateController.dispose();
    countryController.dispose();
    selectCountry.dispose();
    super.onClose();
  }

  @override
  void onInit() {
    super.onInit();
    getProfileInfoProcess();
  }

  /// >> set loading process & Profile Info Model
  final _isLoading = false.obs;
  late ProfileInfoModel _profileInfoModel;

  /// >> get loading process & Profile Info Model
  bool get isLoading => _isLoading.value;
  ProfileInfoModel get profileInfoModel => _profileInfoModel;

  ///* Get profile info api process
  Future<ProfileInfoModel> getProfileInfoProcess() async {
    _isLoading.value = true;
    update();
    await ProfileApiServices.getProfileInfoProcessApi()
        .then((value) {
          _profileInfoModel = value!;
          _setData(_profileInfoModel);
          _isLoading.value = false;
          update();
        })
        .catchError((onError) {
          log.e(onError);
        });
    _isLoading.value = false;
    update();
    return _profileInfoModel;
  }

  void _setData(ProfileInfoModel profileModel) {
    var data = profileModel.data;

    firstNameController.text = data.userInfo.firstname;
    lastNameController.text = data.userInfo.lastname;
    userPhoneNoInputController.text = data.userInfo.mobile;
    addressController.text = data.userInfo.address;
    cityController.text = data.userInfo.city;
    sateController.text = data.userInfo.state;
    zipCodeController.text = data.userInfo.zip;
    userEmailController.text = data.userInfo.email;
    countryController.text = data.userInfo.country;
    selectCountry.text = data.userInfo.country;

    LocalStorage.saveEmail(email: data.userInfo.email);
    // Fix: Save full name correctly using data from API
    String fullName = '${data.userInfo.firstname} ${data.userInfo.lastname}';
    userFullName.text = fullName;
    LocalStorage.saveName(name: fullName);
    LocalStorage.saveNumber(num: data.userInfo.mobile);

    update();
  }

  /// >> set loading process & profile update model
  final _isUpdateLoading = false.obs;
  late CommonSuccessModel _profileUpdateModel;

  /// >> get loading process & profile update model
  bool get isUpdateLoading => _isUpdateLoading.value;
  CommonSuccessModel get profileUpdateModel => _profileUpdateModel;

  Future<CommonSuccessModel> profileUpdateWithOutImageProcess() async {
    _isUpdateLoading.value = true;
    update();

    Map<String, dynamic> inputBody = {
      'firstname': firstNameController.text,
      'lastname': lastNameController.text,
      'mobile': userPhoneNoInputController.text,
      'country': countryController.text,
      'city': cityController.text,
      'state': sateController.text,
      'address': addressController.text,
      'zip': zipCodeController.text,
    };

    await ProfileApiServices.updateProfileWithoutImageApi(body: inputBody)
        .then((value) {
          _profileUpdateModel = value!;
          getProfileInfoProcess();
          update();
        })
        .catchError((onError) {
          log.e(onError);
        });

    _isUpdateLoading.value = false;
    update();
    return _profileUpdateModel;
  }

  // Profile update process with image
  Future<CommonSuccessModel> profileUpdateWithImageProcess(
    RxString userImagePath,
  ) async {
    _isUpdateLoading.value = true;
    update();

    Map<String, String> inputBody = {
      'firstname': firstNameController.text,
      'lastname': lastNameController.text,
      'mobile': userPhoneNoInputController.text,
      'country': countryController.text,
      'city': cityController.text,
      'state': sateController.text,
      'address': addressController.text,
      'zip': zipCodeController.text,
    };

    await ProfileApiServices.updateProfileWithImageApi(
          body: inputBody,
          filepath: userImagePath.value,
        )
        .then((value) {
          _profileUpdateModel = value!;
          getProfileInfoProcess();
          update();
        })
        .catchError((onError) {
          log.e(onError);
        });

    _isUpdateLoading.value = false;
    update();
    return _profileUpdateModel;
  }

  //! delete account Process
  late CommonSuccessModel _deleteAccountModel;

  CommonSuccessModel get deleteAccountModel => _deleteAccountModel;

  Future<CommonSuccessModel> deleteAccountProcess() async {
    _isLoading.value = true;
    update();

    Map<String, dynamic> inputBody = {};
    // delete account api from api service
    await ApiServices.deleteAccountApi(body: inputBody)
        .then((value) {
          _deleteAccountModel = value!;
          LocalStorage.signOut();
          Get.offNamedUntil(Routes.signInScreen, (route) => false);
          _isLoading.value = false;
          update();
        })
        .catchError((onError) {
          log.e(onError);
        });

    _isLoading.value = false;
    update();
    return _deleteAccountModel;
  }

  Future<void> signOutProcess() async {
    _isLoading.value = true;
    update();
    await LocalStorage.signOut();
    Get.offAllNamed(Routes.signInScreen);
    _isLoading.value = false;
    update();
  }
}
