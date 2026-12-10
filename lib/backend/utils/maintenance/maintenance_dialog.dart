// ignore_for_file: deprecated_member_use
import 'package:restart_app/restart_app.dart';

import '../../../utils/basic_screen_imports.dart';
import 'maintenance_model.dart';

class SystemMaintenanceController extends GetxController {
  RxBool maintenanceStatus = false.obs;
}

class MaintenanceDialog {
  void show({required MaintenanceModel maintenanceModel}) {
    Get.dialog(
      WillPopScope(
        onWillPop: () async {
          Restart.restartApp();
          return false;
        },
        child: Dialog(
          insetPadding: EdgeInsets.zero,
          child: Container(
            width: double.infinity,
            height: double.infinity,
            color: Get.isDarkMode
                ? CustomColor.primaryDarkScaffoldBackgroundColor
                : CustomColor.primaryLightScaffoldBackgroundColor,
            padding: EdgeInsets.symmetric(
              horizontal: Dimensions.marginSizeHorizontal * 0.8,
            ),
            child: Center(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      margin: EdgeInsets.symmetric(
                        vertical: Dimensions.marginSizeVertical * 0.5,
                      ),
                      child: maintenanceModel.data.baseUrl.isNotEmpty
                          ? Image.network(
                              "${maintenanceModel.data.baseUrl}/${maintenanceModel.data.imagePath}/${maintenanceModel.data.image}",
                            )
                          : const SizedBox.shrink(),
                    ),
                    TitleHeading3Widget(
                      text: maintenanceModel.data.title,
                      textAlign: TextAlign.center,
                      color: CustomColor.blackColor,
                    ),
                    Container(
                      margin: EdgeInsets.symmetric(
                        vertical: Dimensions.marginSizeVertical * 0.5,
                      ),
                      child: TitleHeading4Widget(
                        text: maintenanceModel.data.details,
                        textAlign: TextAlign.center,
                        color: CustomColor.blackColor,
                      ),
                    ),
                    PrimaryButton(
                      title: "Restart",
                      onPressed: () {
                        Restart.restartApp();
                      },
                      borderColor: CustomColor.primaryLightColor,
                      buttonColor: CustomColor.primaryLightColor,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
      barrierDismissible: false,
    );
  }
}
