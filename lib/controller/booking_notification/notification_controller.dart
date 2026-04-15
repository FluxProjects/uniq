import 'package:uniq/backend/services/booking_and_notification/booking_and_notification_services.dart';
import 'package:uniq/utils/basic_screen_imports.dart';

import '../../backend/model/booking_and_notification/notification_model.dart';
import '../../backend/services/api_services.dart';

class NotificationController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    getNotificationProcess();
  }

  /// >> set loading process & notification list model
  final _isLoading = false.obs;
  NotificationModel? _notificationModel;

  /// >> get loading process & notification list model
  bool get isLoading => _isLoading.value;
  NotificationModel? get notificationModel => _notificationModel;

  ///* Get notification info api process
  Future<void> getNotificationProcess() async {
    _isLoading.value = true;
    update();
    try {
      final value = await BookingAndNotificationServices.getNotificationDataApi();
      if (value != null) _notificationModel = value;
    } catch (e) {
      log.e(e);
    }
    _isLoading.value = false;
    update();
  }
}
