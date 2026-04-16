import '../../../backend/local_storage/local_storage.dart';
import '../../../backend/utils/custom_loading_api.dart';
import '../../../backend/utils/logger.dart';
import '../../../controller/booking_notification/booking_controller.dart';
import '../../../language/language_controller.dart';
import '../../../widgets/no_data_found_widget.dart';
import '../../../controller/navigation/bottom_navbar_controller.dart';
import '../../../controller/payment/payment_controller.dart';
import '../../../routes/routes.dart';
import '../../../utils/basic_screen_imports.dart';
import '../../../widgets/others/custom_back_button.dart';
import '../../../widgets/others/gradient_background_widget.dart';

final log = logger(ScheduleScreenMobile);

class ScheduleScreenMobile extends StatefulWidget {
  const ScheduleScreenMobile({super.key});

  @override
  State<ScheduleScreenMobile> createState() => _ScheduleScreenMobileState();
}

class _ScheduleScreenMobileState extends State<ScheduleScreenMobile> {
  late final BookingController controller;
  late final PaymentController paymentController;

  @override
  void initState() {
    super.initState();
    log.i('📱📱📱 ScheduleScreenMobile initState called 📱📱📱');

    controller = Get.isRegistered<BookingController>()
        ? Get.find<BookingController>()
        : Get.put(BookingController(), permanent: true);
    controller.isParlourBooking.value = true;
    controller.getParlourListProcess();
    controller.getClinicBookingListProcess();

    paymentController = Get.isRegistered<PaymentController>()
        ? Get.find<PaymentController>()
        : Get.put(PaymentController(), permanent: true);
  }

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
        extendBody: true,
        body: Obx(() {
          if (controller.isLoading && controller.bookingModel == null) {
            return const CustomLoadingAPI();
          }
          return _bodyWidget(context);
        }),
        appBar: PrimaryAppBar(
          appBar: AppBar(),
          leading: CustomBackButton(
            onTap: () {
              Get.back();
            },
          ),
          title: TitleHeading2Widget(
            text: 'Bookings',
            fontWeight: FontWeight.bold,
            color: CustomColor.primaryLightColor,
          ),
          backgroundColor: CustomColor.transparentColor,
          elevation: 0,
          autoLeading: false,
          appbarColor: CustomColor.transparentColor,
          centerTitle: true,
        ),
      ),
    );
  }

  GradientBackgroundWidget _bodyWidget(BuildContext context) {
    return GradientBackgroundWidget(
      child: RefreshIndicator(
        onRefresh: () async {
          await controller.getParlourListProcess();
          await controller.getClinicBookingListProcess();
        },
        child: Padding(
          padding: EdgeInsets.only(
            left: Dimensions.paddingSize * .75,
            right: Dimensions.paddingSize * .75,
          ),
          child: Column(
            children: [
              verticalSpace(Dimensions.appBarHeight + Dimensions.heightSize),
              _bookingToggle(context),
              verticalSpace(Dimensions.heightSize * 0.25),
              Expanded(
                child: Obx(() {
                  if (controller.isParlourBooking.value) {
                    if (controller.bookingModel == null) {
                      return controller.isLoading
                          ? const CustomLoadingAPI()
                          : const NoDataFoundWidget();
                    }
                    return controller.bookingModel!.data.bookings.isEmpty
                        ? const NoDataFoundWidget()
                        : _appointmentScheduleWidget(context);
                  } else {
                    if (controller.clinicBookingModel == null) {
                      return controller.isClinicLoading
                          ? const CustomLoadingAPI()
                          : const NoDataFoundWidget();
                    }
                    return controller.clinicBookingModel!.data.bookings.isEmpty
                        ? const NoDataFoundWidget()
                        : _clinicAppointmentScheduleWidget(context);
                  }
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _bookingToggle(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: CustomColor.primaryLightColor.withOpacity(0.3),
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [_tabItem('Salon', true), _tabItem('Clinic', false)],
      ),
    );
  }

  Widget _tabItem(String title, bool isParlourTab) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          controller.isParlourBooking.value = isParlourTab;
        },
        behavior: HitTestBehavior.opaque,
        child: Obx(() {
          bool isActive = isParlourTab
              ? controller.isParlourBooking.value
              : !controller.isParlourBooking.value;
          return Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(
              vertical: Dimensions.paddingSize * 0.75,
            ),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: isActive
                      ? CustomColor.primaryLightColor
                      : Colors.transparent,
                  width: 2,
                ),
              ),
            ),
            child: Center(
              child: Text(
                title,
                style: CustomStyle.darkHeading4TextStyle.copyWith(
                  color: isActive
                      ? CustomColor.primaryLightColor
                      : CustomColor.whiteColor.withOpacity(0.6),
                  fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                  fontSize: Dimensions.headingTextSize3,
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _appointmentScheduleWidget(BuildContext context) {
    if (controller.bookingModel == null) return const SizedBox.shrink();
    var data = controller.bookingModel!.data.bookings;
    var imagePath =
        "${controller.bookingModel!.data.imagePath.baseUrl}/${controller.bookingModel!.data.imagePath.pathLocation}";
    var currency =
        paymentController
            .paymentGatewaysModel
            ?.data
            .paymentGateway[0]
            .currencySymbol ??
        "";
    return ListView.builder(
      padding: EdgeInsets.zero,
      physics: const AlwaysScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: data.length,
      itemBuilder: (BuildContext context, int index) => GestureDetector(
        onTap: () {
          Get.toNamed(
            Routes.scheduleDetailsScreen,
            arguments: {'index': data.length - index - 1, 'isClinic': false},
          );
        },
        child: Container(
          margin: EdgeInsets.symmetric(vertical: Dimensions.paddingSize * 0.15),
          constraints: BoxConstraints(
            minHeight: MediaQuery.of(context).size.height * .13,
          ),
          decoration: BoxDecoration(
            color: CustomColor.primaryLightColor.withOpacity(0.05),
            borderRadius: BorderRadius.circular(Dimensions.radius),
            border: Border.all(
              color: CustomColor.primaryLightColor.withOpacity(0.15),
              width: 1,
            ),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: Dimensions.paddingSize * .35,
            ),
            child: Row(
              crossAxisAlignment: crossStart,
              children: [
                Expanded(
                  flex: 2,
                  child: Container(
                    margin: EdgeInsets.symmetric(
                      vertical: Dimensions.paddingSize * .25,
                    ),
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: NetworkImage(
                          "$imagePath/${data[data.length - index - 1].image}",
                        ),
                        fit: BoxFit.cover,
                        alignment: Alignment.topCenter,
                      ),
                      borderRadius: BorderRadius.circular(Dimensions.radius),
                    ),
                  ),
                ),
                horizontalSpace(Dimensions.widthSize * 1.5),
                Expanded(
                  flex: 3,
                  child: Column(
                    mainAxisAlignment: mainCenter,
                    crossAxisAlignment: crossStart,
                    children: [
                      TitleHeading3Widget(
                        text: data[data.length - index - 1].name,
                        fontWeight: FontWeight.w600,
                        color: CustomColor.whiteColor,
                      ),
                      verticalSpace(Dimensions.heightSize * .3),
                      TitleHeading5Widget(
                        text: data[data.length - index - 1].service.join(''),
                        fontWeight: FontWeight.normal,
                        textOverflow: TextOverflow.ellipsis,
                        maxLines: 2,
                        color: CustomColor.whiteColor.withOpacity(0.6),
                      ),
                      verticalSpace(Dimensions.heightSize * .4),
                      SizedBox(
                        child: TitleHeading4Widget(
                          textOverflow: TextOverflow.ellipsis,
                          text: data[data.length - index - 1].date,
                          color: CustomColor.primaryLightColor,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                      verticalSpace(Dimensions.heightSize * .3),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: _getStatusColor(
                            data[data.length - index - 1].status,
                          ).withOpacity(0.15),
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(
                            color: _getStatusColor(
                              data[data.length - index - 1].status,
                            ),
                          ),
                        ),
                        child: Text(
                          _getStatusText(data[data.length - index - 1].status),
                          style: TextStyle(
                            color: _getStatusColor(
                              data[data.length - index - 1].status,
                            ),
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _clinicAppointmentScheduleWidget(BuildContext context) {
    if (controller.clinicBookingModel == null) return const SizedBox.shrink();
    var data = controller.clinicBookingModel!.data.bookings;
    var imagePath =
        "${controller.clinicBookingModel!.data.imagePath.baseUrl}/${controller.clinicBookingModel!.data.imagePath.pathLocation}";
    var currency = LocalStorage.getBaseCurrency();
    return ListView.builder(
      padding: EdgeInsets.zero,
      physics: const AlwaysScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: data.length,
      itemBuilder: (BuildContext context, int index) => GestureDetector(
        onTap: () {
          Get.toNamed(
            Routes.scheduleDetailsScreen,
            arguments: {'index': data.length - index - 1, 'isClinic': true},
          );
        },
        child: Container(
          margin: EdgeInsets.symmetric(vertical: Dimensions.paddingSize * 0.15),
          constraints: BoxConstraints(
            minHeight: MediaQuery.of(context).size.height * .15,
          ),
          decoration: BoxDecoration(
            color: CustomColor.primaryLightColor.withOpacity(0.05),
            borderRadius: BorderRadius.circular(Dimensions.radius),
            border: Border.all(
              color: CustomColor.primaryLightColor.withOpacity(0.15),
              width: 1,
            ),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: Dimensions.paddingSize * .35,
              vertical: Dimensions.paddingSize * .25,
            ),
            child: Row(
              crossAxisAlignment: crossStart,
              children: [
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.22,
                  child: Container(
                    margin: EdgeInsets.symmetric(
                      vertical: Dimensions.paddingSize * .1,
                    ),
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: NetworkImage(
                          "$imagePath/${data[data.length - index - 1].image}",
                        ),
                        fit: BoxFit.cover,
                        alignment: Alignment.topCenter,
                      ),
                      borderRadius: BorderRadius.circular(Dimensions.radius),
                    ),
                  ),
                ),
                horizontalSpace(Dimensions.widthSize * 1.5),
                Expanded(
                  child: Column(
                    mainAxisAlignment: mainCenter,
                    crossAxisAlignment: crossStart,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TitleHeading3Widget(
                        text: data[data.length - index - 1].name,
                        fontWeight: FontWeight.w600,
                        color: CustomColor.whiteColor,
                      ),
                      verticalSpace(Dimensions.heightSize * .2),
                      TitleHeading5Widget(
                        text: data[data.length - index - 1].service.join(''),
                        fontWeight: FontWeight.normal,
                        textOverflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        color: CustomColor.whiteColor.withOpacity(0.6),
                      ),
                      verticalSpace(Dimensions.heightSize * .2),
                      TitleHeading5Widget(
                        textOverflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        text:
                            "${data[data.length - index - 1].date} (${data[data.length - index - 1].fromTime} - ${data[data.length - index - 1].toTime})",
                        color: CustomColor.primaryLightColor,
                        fontWeight: FontWeight.normal,
                      ),
                      verticalSpace(Dimensions.heightSize * .2),
                      Row(
                        children: [
                          TitleHeading5Widget(
                            text:
                                "${Get.find<LanguageController>().getTranslation(Strings.price.tr)}: ",
                            color: CustomColor.whiteColor,
                          ),
                          TitleHeading5Widget(
                            text:
                                "$currency ${double.parse(data[data.length - index - 1].price).toStringAsFixed(2)}",
                            color: CustomColor.primaryLightColor,
                            fontWeight: FontWeight.normal,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Get status text based on status code
  String _getStatusText(int status) {
    switch (status) {
      case 1:
        return 'Review Payment';
      case 2:
        return 'Pending';
      case 3:
        return 'Confirm Payment';
      case 4:
        return 'On Hold';
      case 5:
        return 'Settled';
      case 6:
        return 'Completed';
      case 7:
        return 'Canceled';
      case 8:
        return 'Failed';
      case 9:
        return 'Refunded';
      case 10:
        return 'Delayed';
      default:
        return 'Unknown';
    }
  }

  // Get status color based on status code
  Color _getStatusColor(int status) {
    switch (status) {
      case 1:
        return Colors.amber; // Review Payment
      case 2:
        return Colors.orange; // Pending
      case 3:
        return Colors.blue; // Confirm Payment
      case 4:
        return Colors.deepOrange; // On Hold
      case 5:
        return Colors.teal; // Settled
      case 6:
        return Colors.green; // Completed
      case 7:
        return Colors.red; // Canceled
      case 8:
        return Colors.red.shade700; // Failed
      case 9:
        return Colors.purple; // Refunded
      case 10:
        return Colors.brown; // Delayed
      default:
        return Colors.grey;
    }
  }
}
