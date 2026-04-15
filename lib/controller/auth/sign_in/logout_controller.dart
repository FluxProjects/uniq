import 'package:uniq/backend/services/auth/auth_api_services.dart';
import 'package:get/get.dart';

import '../../../backend/local_storage/local_storage.dart';
import '../../../backend/model/common/common_success_model.dart';
import '../../../backend/services/api_services.dart';
import '../../../routes/routes.dart';

class LogOutController extends GetxController {
  final _isLoading = false.obs;

  bool get isLoading => _isLoading.value;
  late CommonSuccessModel _logOutModel;

  CommonSuccessModel get dashBoardModel => _logOutModel;

  Future<CommonSuccessModel> logOutProcess() async {
    _isLoading.value = true;
    update();

    // calling  from api service
    await AuthApiServices.signOutProcessApi()
        .then((value) {
          _logOutModel = value!;
          LocalStorage.signOut();
          Get.offNamedUntil(Routes.signInScreen, (route) => false);
          update();
        })
        .catchError((onError) {
          log.e(onError);
          // Clear local storage even if API call fails
          LocalStorage.signOut();
          Get.offNamedUntil(Routes.signInScreen, (route) => false);
        });
    update();
    return _logOutModel;
  }
}
