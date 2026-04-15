import 'package:intl/intl.dart';

import '/backend/utils/custom_loading_api.dart';
import '/controller/booking_notification/notification_controller.dart';
import '/widgets/no_data_found_widget.dart';
import '/widgets/notification_card.dart';
import '../../../../utils/basic_screen_imports.dart';
import '../../../../widgets/others/custom_back_button.dart';
import '../../../../widgets/others/gradient_background_widget.dart';

class NotificationScreenMobile extends StatelessWidget {
  NotificationScreenMobile({super.key});
  final controller = Get.put(NotificationController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(
        () => controller.isLoading
            ? const CustomLoadingAPI()
            : _bodyWidget(context),
      ),
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.transparent,
      appBar: PrimaryAppBar(
        appBar: AppBar(),
        title: TitleHeading2Widget(
          text: Strings.notification.tr,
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
        appbarColor: CustomColor.transparentColor,
        centerTitle: false,
      ),
    );
  }

  GradientBackgroundWidget _bodyWidget(BuildContext context) {
    var data = controller.notificationModel?.data.notification ?? [];
    return GradientBackgroundWidget(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: Dimensions.widthSize),
        child: data.isEmpty
            ? const NoDataFoundWidget()
            : ListView.builder(
                padding: EdgeInsets.only(
                  top: Dimensions.heightSize,
                  bottom: Dimensions.heightSize * 2,
                ),
                physics: const AlwaysScrollableScrollPhysics(),
                itemCount: data.length,
                itemBuilder: (context, index) {
                  final item = data[data.length - index - 1];
                  DateTime? dateTime;
                  try {
                    dateTime = DateFormat("dd MMMM, yyyy").parse(item.message.date);
                  } catch (_) {}
                  return NotificationCardWidget(
                    title: item.message.title,
                    title2: item.message.parlour,
                    day: dateTime != null ? DateFormat("dd").format(dateTime) : '',
                    month: dateTime != null ? DateFormat("MMM").format(dateTime) : '',
                    schedule: "${item.message.fromTime} - ${item.message.toTime}",
                    status: item.message.success,
                  );
                },
              ),
      ),
    );
  }
}
