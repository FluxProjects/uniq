import 'package:uniq/controller/payment/payment_controller.dart';
import 'package:uniq/language/language_controller.dart';
import '../../../backend/local_storage/local_storage.dart';

import '../../../controller/booking_notification/booking_controller.dart';
import '../../../utils/basic_screen_imports.dart';
import '../../../backend/utils/custom_loading_api.dart';
import '../../../widgets/no_data_found_widget.dart';

class ScheduleDetailsScreen extends StatelessWidget {
  final controller = Get.isRegistered<BookingController>()
      ? Get.find<BookingController>()
      : Get.put(BookingController(), permanent: true);
  final paymentController = Get.isRegistered<PaymentController>()
      ? Get.find<PaymentController>()
      : Get.put(PaymentController(), permanent: true);
  late final int index;
  late final int tabIndex;

  ScheduleDetailsScreen({super.key}) {
    if (Get.arguments is Map) {
      index = Get.arguments['index'] ?? 0;
      tabIndex = Get.arguments['tabIndex'] ?? 0;
    } else {
      index = Get.arguments ?? 0;
      tabIndex = 0;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustomColor.blackColor,
      appBar: PrimaryAppBar(
        appBar: AppBar(),
        title: TitleHeading2Widget(
          text: Strings.bookingDetails.tr,
          fontWeight: FontWeight.bold,
          color: CustomColor.primaryLightColor,
        ),
        backgroundColor: CustomColor.transparentColor,
        elevation: 0,
        autoLeading: true,
        appbarColor: CustomColor.transparentColor,
        centerTitle: true,
      ),
      body: Obx(() {
        if (controller.isLoading ||
            controller.isClinicLoading ||
            controller.isLifestyleLoading ||
            paymentController.isLoading) {
          return const CustomLoadingAPI();
        }

        final bookingData = tabIndex == 1
            ? controller.clinicBookingModel
            : (tabIndex == 2
                ? controller.lifestyleBookingModel
                : controller.bookingModel);
        if (bookingData == null ||
            bookingData.data.bookings.isEmpty ||
            index >= bookingData.data.bookings.length) {
          return Center(child: NoDataFoundWidget());
        }

        return _bodyWidget(context);
      }),
    );
  }

  Widget _bodyWidget(BuildContext context) {
    return Container(
      color: CustomColor.blackColor,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSize),
        child: ListView(
          physics: const BouncingScrollPhysics(),
          children: [
            verticalSpace(Dimensions.heightSize),
            _infoCard(
              context,
              title: tabIndex == 1
                  ? "Clinic Details"
                  : (tabIndex == 2 ? "Lifestyle Details" : Strings.parlourDetails.tr),
              icon: Icons.store_outlined,
              child: _parlourDetailsWidget(context),
            ),
            _infoCard(
              context,
              title: Strings.serviceInformation.tr,
              icon: Icons.content_cut_outlined,
              child: _serviceInformationWidget(context),
            ),
            _infoCard(
              context,
              title: Strings.scheduleInformation.tr,
              icon: Icons.event_available_outlined,
              child: _scheduleInfoWidget(context),
            ),
            _infoCard(
              context,
              title: Strings.paymentInformation.tr,
              icon: Icons.payments_outlined,
              child: _paymentInformationWidget(context),
            ),
            verticalSpace(Dimensions.heightSize * 2),
          ],
        ),
      ),
    );
  }

  Widget _infoCard(
    BuildContext context, {
    required String title,
    required IconData icon,
    required Widget child,
  }) {
    return Container(
      padding: EdgeInsets.all(Dimensions.paddingSize * 0.7),
      margin: EdgeInsets.only(bottom: Dimensions.heightSize),
      decoration: BoxDecoration(
        color: CustomColor.whiteColor.withOpacity(0.05),
        borderRadius: BorderRadius.circular(Dimensions.radius * 1.5),
        border: Border.all(
          color: CustomColor.primaryLightColor.withOpacity(0.3),
          width: 1.2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: CustomColor.primaryLightColor, size: 24),
              horizontalSpace(Dimensions.widthSize),
              TitleHeading3Widget(
                text: title,
                fontWeight: FontWeight.bold,
                color: CustomColor.primaryLightColor,
              ),
            ],
          ),
          verticalSpace(Dimensions.heightSize * 0.5),
          Divider(color: CustomColor.primaryLightColor.withOpacity(0.2)),
          verticalSpace(Dimensions.heightSize * 0.5),
          child,
        ],
      ),
    );
  }

  Column _parlourDetailsWidget(BuildContext context) {
    final bookingData = tabIndex == 1
        ? controller.clinicBookingModel
        : (tabIndex == 2
            ? controller.lifestyleBookingModel
            : controller.bookingModel);
    final datum = bookingData!.data.bookings[index];

    return Column(
      children: [
        verticalSpace(Dimensions.heightSize),
        _parlourWidget(
          context,
          tabIndex == 1 ? "Clinic Name" : (tabIndex == 2 ? "Booking Name" : Strings.parlourName.tr),
          datum.name,
        ),
        _parlourWidget(context, Strings.contact.tr, datum.contact),
        _parlourWidget(
          context,
          tabIndex == 1 ? "Clinic Address" : (tabIndex == 2 ? "Address" : Strings.parlourAddress.tr),
          datum.address,
        ),
      ],
    );
  }

  Column _parlourWidget(BuildContext context, text1, text2) {
    return Column(
      children: [
        _parlourInfoWidget(context, text1, text2),
        verticalSpace(Dimensions.heightSize * 0.5),
        _customDividerWidget(context),
        verticalSpace(Dimensions.heightSize * 0.5),
      ],
    );
  }

  Row _parlourInfoWidget(BuildContext context, text1, text2) {
    return Row(
      mainAxisAlignment: mainSpaceBet,
      children: [
        TitleHeading4Widget(
          text: "${Get.find<LanguageController>().getTranslation(text1)} :",
          color: CustomColor.whiteColor.withOpacity(0.6),
        ),
        horizontalSpace(Dimensions.widthSize),
        Expanded(
          child: TitleHeading4Widget(
            text: text2.toString(),
            maxLines: 2,
            textAlign: TextAlign.end,
            textOverflow: TextOverflow.ellipsis,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Divider _customDividerWidget(BuildContext context) {
    return Divider(
      thickness: 1,
      height: 1,
      color: CustomColor.whiteColor.withOpacity(0.05),
    );
  }

  Column _serviceInformationWidget(BuildContext context) {
    final bookingData = tabIndex == 1
        ? controller.clinicBookingModel
        : (tabIndex == 2
            ? controller.lifestyleBookingModel
            : controller.bookingModel);
    final datum = bookingData!.data.bookings[index];

    return Column(
      children: [
        verticalSpace(Dimensions.heightSize),
        _parlourWidget(
          context,
          Strings.serviceName.tr,
          datum.service.join(', '),
        ),
      ],
    );
  }

  Column _scheduleInfoWidget(BuildContext context) {
    final bookingData = tabIndex == 1
        ? controller.clinicBookingModel
        : (tabIndex == 2
            ? controller.lifestyleBookingModel
            : controller.bookingModel);
    final datum = bookingData!.data.bookings[index];

    return Column(
      children: [
        verticalSpace(Dimensions.heightSize),
        _parlourWidget(context, Strings.date.tr, datum.date),
        _parlourWidget(
          context,
          Strings.time.tr,
          "${datum.fromTime} - ${datum.toTime}",
        ),
        _parlourWidget(
          context,
          Strings.serialNumber.tr,
          datum.serialNumber.toString(),
        ),
      ],
    );
  }

  Column _paymentInformationWidget(BuildContext context) {
    final bookingData = tabIndex == 1
        ? controller.clinicBookingModel
        : (tabIndex == 2
            ? controller.lifestyleBookingModel
            : controller.bookingModel);
    final datum = bookingData!.data.bookings[index];

    var symbol = LocalStorage.getBaseCurrency() ?? "";

    return Column(
      children: [
        verticalSpace(Dimensions.heightSize),
        _parlourWidget(context, Strings.paymentMethod.tr, datum.paymentMethod),
        _parlourWidget(
          context,
          Strings.totalServicePrice.tr,
          "$symbol${double.tryParse(datum.price)?.toStringAsFixed(2) ?? datum.price}",
        ),
        _parlourWidget(
          context,
          Strings.feesAndCharge.tr,
          "$symbol${double.tryParse(datum.totalCharge)?.toStringAsFixed(2) ?? datum.totalCharge}",
        ),
        _parlourWidget(
          context,
          Strings.totalPayableAmount.tr,
          "$symbol${double.tryParse(datum.payablePrice)?.toStringAsFixed(2) ?? datum.payablePrice}",
        ),
      ],
    );
  }
}
