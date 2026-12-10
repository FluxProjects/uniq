import 'package:intl/intl.dart';

import '../../../../backend/local_storage/local_storage.dart';
import '../../../../backend/utils/custom_loading_api.dart';
import '../../../../backend/utils/custom_snackbar.dart';
import '../../../../controller/navigation/home/clinic_home_screen_controller.dart';
import '../../../../language/language_controller.dart';
import '../../../../utils/basic_screen_imports.dart';
import '../../../../widgets/inputs/choice_widget.dart';
import '../../../../widgets/inputs/schedule_book_choice_widget.dart';

import '../../../../widgets/others/custom_back_button.dart';

class ClinicScheduleBookScreenMobile extends StatelessWidget {
  final controller = Get.find<ClinicHomeScreenController>();

  ClinicScheduleBookScreenMobile({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (pop, value) async {},
      child: Scaffold(
        body: Obx(
          () => controller.isLoading || controller.isServiceLoading
              ? const CustomLoadingAPI()
              : _bodyWidget(context),
        ),
        extendBodyBehindAppBar: true,
        backgroundColor: CustomColor.blackColor,
        appBar: PrimaryAppBar(
          title: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.event_note, color: CustomColor.primaryLightColor),
              horizontalSpace(Dimensions.widthSize),
              Flexible(
                child: TitleHeading2Widget(
                  text: controller.selectedClinic?.name ?? Strings.appName,
                  color: CustomColor.primaryLightColor,
                  fontWeight: FontWeight.bold,
                  textOverflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ),
            ],
          ),
          backgroundColor: CustomColor.transparentColor,
          elevation: 0,
          autoLeading: true,
          appbarColor: CustomColor.transparentColor,
        ),
        bottomNavigationBar: _bookAppointmentButtonWidget(context),
      ),
    );
  }

  Widget _bodyWidget(BuildContext context) {
    if (controller.selectedClinic == null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 50, color: CustomColor.whiteColor),
            verticalSpace(Dimensions.heightSize),
            TitleHeading3Widget(
              text: "Clinic data not available",
              color: CustomColor.whiteColor,
            ),
          ],
        ),
      );
    }
    return Container(
      color: CustomColor.blackColor,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        children: [
          _clinicBannerWidget(context),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.w),
            child: Column(
              crossAxisAlignment: crossStart,
              children: [
                _infoCardWidget(context),
                _serviceTypeAndPriceWidget(context),
                _selectDateWidget(context),
                _availableSlotTextAndSlotWidget(context),
                _messageWidget(context),
                verticalSpace(Dimensions.heightSize),
              ],
            ),
          ),
        ],
      ),
    );
  }

  //type text widget and choice widget
  SizedBox _serviceTypeAndPriceWidget(BuildContext context) {
    if (controller.selectedClinic == null) return const SizedBox();
    return SizedBox(
      child: Column(
        crossAxisAlignment: crossStart,
        children: [
          verticalSpace(Dimensions.heightSize),
          TitleHeading4Widget(
            text: Strings.serviceSelect.tr,
            textAlign: TextAlign.start,
            fontWeight: FontWeight.bold,
          ),
          verticalSpace(Dimensions.heightSize * .5),
          Wrap(
            spacing: 0,
            runSpacing: Dimensions.marginSizeVertical * .35,
            children: List.generate(controller.type.length, (index) {
              bool isSelected = controller.selectedIndices.contains(index);

              return GestureDetector(
                onTap: () {
                  controller.toggleSelection(index);
                },
                child: ScheduleBookChoiceWidget(
                  primaryText: controller.type[index].type,
                  textColor: isSelected
                      ? CustomColor.primaryLightColor
                      : CustomColor.whiteColor.withValues(alpha: .40),
                  onTap: () {
                    controller.toggleSelection(index);
                  },
                  containerColor: isSelected
                      ? CustomColor.primaryLightColor.withOpacity(0.1)
                      : CustomColor.transparentColor,
                  borderColor: isSelected
                      ? CustomColor.primaryLightColor
                      : CustomColor.whiteColor.withValues(alpha: .40),
                  secondaryText:
                      "${LocalStorage.getBaseCurrency()}${double.parse(controller.type[index].price).toStringAsFixed(2)}",
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  //select date text widget and date picker widget
  SizedBox _selectDateWidget(BuildContext context) {
    if (controller.selectedClinic == null) return const SizedBox();
    final args = Get.arguments;
    return SizedBox(
      child: Column(
        crossAxisAlignment: crossStart,
        children: [
          verticalSpace(Dimensions.heightSize * .25),
          TitleHeading4Widget(
            padding: EdgeInsets.only(
              top: Dimensions.paddingSize * .75,
              bottom: Dimensions.paddingSize * .25,
            ),
            text: Strings.selectDate.tr,
            fontWeight: FontWeight.bold,
          ),
          verticalSpace(Dimensions.heightSize * .25),
          Container(
            height: Dimensions.buttonHeight * .90,
            decoration: BoxDecoration(
              color: CustomColor.whiteColor.withOpacity(0.05),
              borderRadius: BorderRadius.circular(Dimensions.radius),
              border: Border.all(
                color: CustomColor.primaryLightColor.withOpacity(0.3),
                width: 1.2,
              ),
            ),
            child: InkWell(
              onTap: () {
                if (args != null && args is Map) {
                  final offDaysRaw = args['offDays'];
                  if (offDaysRaw != null && offDaysRaw.isNotEmpty) {
                    controller.addOffDays(offDaysRaw);
                  }
                }
                debugPrint('-------------------');
                debugPrint("${controller.selectedClinicOffDays}");
                controller.selectDate();
              },
              child: Row(
                mainAxisAlignment: mainSpaceBet,
                children: [
                  Expanded(
                    flex: 6,
                    child: Padding(
                      padding: EdgeInsets.only(
                        left: Dimensions.paddingSize * .5,
                      ),
                      child: Obx(
                        () => TitleHeading4Widget(
                          text: DateFormat(
                            'dd MMMM, yyyy',
                          ).format(controller.selectedDate.value),
                          fontWeight: FontWeight.bold,
                          color: CustomColor.primaryLightColor,
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Icon(
                      Icons.calendar_month_outlined,
                      color: CustomColor.primaryLightColor,
                      size: Dimensions.iconSizeDefault,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  //available slot and slot time  choice widget
  SizedBox _availableSlotTextAndSlotWidget(BuildContext context) {
    return SizedBox(
      child: Column(
        crossAxisAlignment: crossStart,
        children: [
          verticalSpace(Dimensions.heightSize * .5),
          TitleHeading4Widget(
            text: Strings.availableSlot.tr,
            textAlign: TextAlign.start,
            fontWeight: FontWeight.bold,
          ),
          verticalSpace(Dimensions.heightSize * .75),
          //
          Wrap(
            spacing: 0, // gap between adjacent chips
            runSpacing: Dimensions.marginSizeVertical * .35,
            children: List.generate(controller.availableSlot.length, (index) {
              return Obx(
                () => ChoiceWidget(
                  text: controller.availableSlot[index],
                  textColor: controller.isAvailableSlotSelected.value == index
                      ? CustomColor.primaryLightColor
                      : CustomColor.whiteColor.withOpacity(0.4),
                  onTap: () {
                    final parts = controller.availableSlot[index].split(' - ');
                    final fromParts = parts[0].trim().split(':');
                    final slotHour = int.tryParse(fromParts[0]) ?? 0;
                    final slotMinute = int.tryParse(fromParts.length > 1 ? fromParts[1] : '0') ?? 0;
                    final now = DateTime.now();
                    final isToday = controller.selectedDate.value.year == now.year &&
                        controller.selectedDate.value.month == now.month &&
                        controller.selectedDate.value.day == now.day;
                    final slotIsFuture = !isToday ||
                        slotHour > now.hour ||
                        (slotHour == now.hour && slotMinute > now.minute);
                    if (slotIsFuture || controller.isPresentDate.value) {
                      controller.isAvailableSlotSelected.value = index;
                      controller.available.value = true;
                    } else {
                      if (controller.selectedIndices.isNotEmpty) {
                        CustomSnackBar.error(Strings.timeNotAvailable.tr);
                      }
                    }
                  },
                  containerColor:
                      controller.isAvailableSlotSelected.value == index
                      ? CustomColor.primaryLightColor.withOpacity(0.1)
                      : CustomColor.transparentColor,
                  borderColor: controller.isAvailableSlotSelected.value == index
                      ? CustomColor.primaryLightColor
                      : CustomColor.whiteColor.withValues(alpha: .40),
                ),
              );
            }),
          ),
          verticalSpace(Dimensions.paddingSize * .5),
        ],
      ),
    );
  }

  //book appointment button  widget

  Widget _bookAppointmentButtonWidget(BuildContext context) {
    if (controller.selectedClinic == null) return const SizedBox();
    return Container(
      padding: EdgeInsets.all(Dimensions.paddingSize),
      decoration: BoxDecoration(
        color: CustomColor.blackColor,
        border: Border(
          top: BorderSide(
            color: CustomColor.primaryLightColor.withOpacity(0.3),
            width: 1,
          ),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Obx(
          () => controller.isCheckoutLoading
              ? const SizedBox(
                  height: 50,
                  child: Center(child: CustomLoadingAPI()),
                )
              : PrimaryButton(
                  height: Dimensions.buttonHeight * .8,
                  title: Strings.bookAppointment.tr,
                  fontSize: Dimensions.headingTextSize3,
                  onPressed: () {
                    if (controller.selectedIndices.isEmpty) {
                      CustomSnackBar.error("Please select a service first");
                    } else if (controller.isAvailableSlotSelected.value == -1) {
                      CustomSnackBar.error("Please select a time slot");
                    } else if (controller.available.value) {
                      controller.checkoutClinicProcess();
                    } else {
                      CustomSnackBar.error(Strings.timeNotAvailable.tr);
                    }
                  },
                  borderColor: CustomColor.primaryLightColor,
                  buttonColor: CustomColor.primaryLightColor,
                ),
        ),
      ),
    );
  }

  Widget _infoCardWidget(BuildContext context) {
    if (controller.selectedClinic == null) return const SizedBox();
    var data = controller.selectedClinic!;
    return Container(
      padding: EdgeInsets.all(Dimensions.paddingSize * 0.7),
      margin: EdgeInsets.only(bottom: Dimensions.heightSize),
      decoration: BoxDecoration(
        color: CustomColor.whiteColor.withOpacity(0.05),
        borderRadius: BorderRadius.circular(Dimensions.radius * 1.5),
        border: Border.all(
          color: CustomColor.primaryLightColor.withOpacity(0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Row 1: Rating (40%) and Experience (60%)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 2,
                child: Row(
                  children: [
                    Icon(
                      Icons.star,
                      color: CustomColor.primaryLightColor,
                      size: 18,
                    ),
                    horizontalSpace(Dimensions.widthSize * 0.5),
                    TitleHeading4Widget(
                      text: "4.8",
                      color: CustomColor.whiteColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ],
                ),
              ),
              horizontalSpace(Dimensions.widthSize * 0.5),
              Expanded(
                flex: 3,
                child: Row(
                  children: [
                    Icon(
                      Icons.work_outline,
                      color: CustomColor.primaryLightColor,
                      size: 18,
                    ),
                    horizontalSpace(Dimensions.widthSize * 0.5),
                    Expanded(
                      child: TitleHeading4Widget(
                        text: "${data.experience} years experience",
                        color: CustomColor.whiteColor.withOpacity(0.7),
                        maxLines: 1,
                        textOverflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          verticalSpace(Dimensions.heightSize),
          // Row 2: Address (40%) and Distance (60%)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 2,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.location_on_outlined,
                      color: CustomColor.primaryLightColor,
                      size: 18,
                    ),
                    horizontalSpace(Dimensions.widthSize * 0.5),
                    Expanded(
                      child: TitleHeading4Widget(
                        text: data.address,
                        color: CustomColor.whiteColor.withOpacity(0.7),
                        maxLines: 2,
                        textOverflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
              horizontalSpace(Dimensions.widthSize * 0.5),
              Expanded(
                flex: 3,
                child: Row(
                  children: [
                    Icon(
                      Icons.location_on,
                      color: CustomColor.primaryLightColor,
                      size: 18,
                    ),
                    horizontalSpace(Dimensions.widthSize * 0.5),
                    Flexible(
                      child: TitleHeading4Widget(
                        text: "2.5 km",
                        color: CustomColor.whiteColor.withOpacity(0.6),
                        textOverflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Column _messageWidget(BuildContext context) {
    return Column(
      crossAxisAlignment: crossStart,
      children: [
        Row(
          children: [
            Flexible(
              child: TitleHeading4Widget(
                text: Strings.message.tr,
                textAlign: TextAlign.start,
              ),
            ),
            Flexible(
              child: TitleHeading4Widget(
                text:
                    "(${Get.find<LanguageController>().getTranslation(Strings.optional.tr)})",
                textAlign: TextAlign.start,
                color: CustomColor.primaryLightColor,
              ),
            ),
          ],
        ),
        verticalSpace(Dimensions.heightSize),
        PrimaryTextInputWidget(
          controller: controller.messageController,
          hintText: Strings.message.tr,
          color: Colors.transparent,
          borderColor: CustomColor.primaryLightColor,
        ),
        verticalSpace(Dimensions.heightSize),
      ],
    );
  }

  Widget _clinicBannerWidget(BuildContext context) {
    if (controller.selectedClinic == null || controller.clinicListModel == null)
      return const SizedBox();
    var data = controller.selectedClinic!;

    // Safety check for clinicListModel
    if (controller.clinicListModel?.data.clinicImagePath == null)
      return const SizedBox();

    var imagePath =
        "${controller.clinicListModel!.data.clinicImagePath.baseUrl}/${controller.clinicListModel!.data.clinicImagePath.pathLocation}";
    return Container(
      width: double.infinity,
      height: MediaQuery.sizeOf(context).height * 0.22,
      margin: EdgeInsets.only(bottom: Dimensions.heightSize * 2),
      decoration: BoxDecoration(
        image: DecorationImage(
          image: NetworkImage("$imagePath/${data.image}"),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
