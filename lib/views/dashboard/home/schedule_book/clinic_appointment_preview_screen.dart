import 'package:uniq/language/language_controller.dart';

import '../../../../backend/utils/custom_loading_api.dart';
import '../../../../controller/navigation/home/clinic_home_screen_controller.dart';
import '../../../../controller/payment/clinic_payment_controller.dart';
import '../../../../routes/routes.dart';
import '../../../../utils/basic_screen_imports.dart';
import '../../../../widgets/others/custom_back_button.dart';
import '../../../../widgets/others/gradient_background_widget.dart';

class ClinicAppointmentPreviewScreen extends StatelessWidget {
  ClinicAppointmentPreviewScreen({super.key});

  ClinicHomeScreenController get controller =>
      Get.find<ClinicHomeScreenController>();
  ClinicPaymentController get paymentController =>
      Get.isRegistered<ClinicPaymentController>()
          ? Get.find<ClinicPaymentController>()
          : Get.put(ClinicPaymentController(), permanent: true);

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (pop, value) async {
        Get.back();
      },
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Obx(
          () => controller.isCheckoutLoading || paymentController.isLoading
              ? const CustomLoadingAPI()
              : _bodyWidget(context),
        ),
        extendBodyBehindAppBar: true,
        appBar: PrimaryAppBar(
          appBar: AppBar(),
          title: TitleHeading2Widget(
            text: Strings.appointmentPreview.tr,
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
      ),
    );
  }

  GradientBackgroundWidget _bodyWidget(BuildContext context) {
    return GradientBackgroundWidget(
      child: ListView(
        padding: EdgeInsets.symmetric(
          horizontal: Dimensions.widthSize * 2,
          vertical: Dimensions.heightSize * 9,
        ),
        children: [
          _checkoutDetailsWidget(context),
          _paymentMethodWidget(context),
          verticalSpace(Dimensions.heightSize * 2),
          Obx(
            () => paymentController.isPaymentConfirmLoading
                ? const CustomLoadingAPI()
                : _buttonWidget(context),
          ),
        ],
      ),
    );
  }

  Column _clinicRowWidget(BuildContext context, text1, text2) {
    return Column(
      children: [
        _clinicInfoWidget(context, text1, text2),
        verticalSpace(Dimensions.heightSize * 0.5),
        _customDividerWidget(context),
        verticalSpace(Dimensions.heightSize * 0.5),
      ],
    );
  }

  Row _clinicInfoWidget(BuildContext context, text1, text2) {
    return Row(
      mainAxisAlignment: mainSpaceBet,
      children: [
        TitleHeading4Widget(
          text: "${Get.find<LanguageController>().getTranslation(text1)} :",
        ),
        SizedBox(
          width: Dimensions.widthSize * 11,
          child: TitleHeading5Widget(text: text2),
        ),
      ],
    );
  }

  Divider _customDividerWidget(BuildContext context) {
    return const Divider(thickness: 1, height: 1);
  }

  Container _checkoutDetailsWidget(BuildContext context) {
    if (controller.clinicListModel == null) return Container();
    var data = controller.clinicListModel!.data.clinicList;
    var data2 = controller.checkoutModel!.data;
    return Container(
      padding: EdgeInsets.all(Dimensions.paddingSize * 0.5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(Dimensions.radius),
        border: Border.all(color: CustomColor.primaryLightColor),
      ),
      child: Column(
        children: [
          _clinicRowWidget(
            context,
            "Clinic Name",
            controller.selectedClinic?.name ?? Strings.appName,
          ),
          _clinicRowWidget(
            context,
            Strings.serviceType.tr,
            data2.service.join(','),
          ),
          _clinicRowWidget(context, Strings.schedule.tr, data2.date),
          _clinicRowWidget(
            context,
            Strings.amount.tr,
            double.parse(data2.price).toStringAsFixed(2),
          ),
          _clinicRowWidget(
            context,
            Strings.feesAndCharge.tr,
            double.parse(data2.totalCharge).toStringAsFixed(2),
          ),
          _clinicRowWidget(
            context,
            Strings.totalPayableAmount.tr,
            double.parse(data2.payablePrice).toStringAsFixed(2),
          ),
        ],
      ),
    );
  }

  Column _paymentMethodWidget(BuildContext context) {
    return Column(
      crossAxisAlignment: crossStart,
      mainAxisAlignment: mainStart,
      children: [
        verticalSpace(Dimensions.heightSize),
        TitleHeading3Widget(
          text: Strings.selectPaymentMethod.tr,
          fontWeight: FontWeight.bold,
        ),
        verticalSpace(Dimensions.heightSize),
        _paymentOptionsWidget(context),
      ],
    );
  }

  GridView _paymentOptionsWidget(BuildContext context) {
    if (paymentController.paymentGatewaysModel == null) {
      return GridView.count(
        crossAxisCount: 1,
        shrinkWrap: true,
        children: const [],
      );
    }
    var data = paymentController.paymentGatewaysModel!.data.paymentGateway;

    var imagePath =
        "${paymentController.paymentGatewaysModel!.data.imagePath.baseUrl}/${paymentController.paymentGatewaysModel!.data.imagePath.pathLocation}";
    return GridView.builder(
      padding: EdgeInsets.zero,
      shrinkWrap: true,
      physics: const BouncingScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10.0,
        mainAxisSpacing: 10.0,
        childAspectRatio: 18 / 5,
      ),
      itemCount: data.where((g) => g.alias.contains('myfatoorah')).length,
      itemBuilder: (BuildContext context, int index) {
        final myfatoorahGateways = data.where((g) => g.alias.contains('myfatoorah')).toList();
        // bool isCash = index == data.length; // commented out: cash payment hidden
        final gateway = myfatoorahGateways[index];
        return Obx(
          () => GestureDetector(
            onTap: () {
              paymentController.selectIndex.value = index;
            },
            child: Container(
              decoration: BoxDecoration(
                color: paymentController.selectIndex.value == index
                    ? CustomColor.primaryLightColor.withValues(alpha: 0.2)
                    : CustomColor.transparentColor,
                border: Border.all(
                  color: paymentController.selectIndex.value == index
                      ? CustomColor.primaryLightColor.withValues(alpha: 0.2)
                      : CustomColor.whiteColor.withValues(alpha: 0.5),
                  width: 1.5,
                ),
                borderRadius: BorderRadius.circular(Dimensions.radius),
              ),
              child: Row(
                mainAxisAlignment: mainStart,
                children: [
                  horizontalSpace(Dimensions.widthSize),
                  Image.network(
                    "$imagePath/${gateway.image}",
                    height: 25,
                    width: 25,
                  ),
                  TitleHeading5Widget(
                    textAlign: TextAlign.center,
                    padding: EdgeInsets.symmetric(
                      horizontal: Dimensions.widthSize * 0.5,
                    ),
                    text: gateway.name,
                    color: CustomColor.primaryLightColor,
                    fontWeight: FontWeight.bold,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  PrimaryButton _buttonWidget(BuildContext context) {
    if (paymentController.paymentGatewaysModel == null) {
      return PrimaryButton(
        title: Strings.payment.tr,
        onPressed: () {},
        borderColor: CustomColor.primaryLightColor,
        buttonColor: CustomColor.primaryLightColor,
      );
    }
    var data2 = controller.checkoutModel!.data.slug;
    var data = paymentController.paymentGatewaysModel!.data.paymentGateway;
    return PrimaryButton(
      title: Strings.payment.tr,
      onPressed: () {
        final myfatoorahGateways = data.where((g) => g.alias.contains('myfatoorah')).toList();
        final selected = myfatoorahGateways[paymentController.selectIndex.value];
        // if (paymentController.selectIndex.value == data.length) {
        //   // Cash Payment logic
        //   paymentController.clinicCashPaymentProcess(data2);
        // } else if (data[paymentController.selectIndex.value].id == 1) {
        //   paymentController.clinicAddMoneyPaypal(data2, data[paymentController.selectIndex.value].id);
        // } else if (data[paymentController.selectIndex.value].alias.contains("paystack")) {
        //   paymentController.clinicPaystackConfirmProcess(data2, data[paymentController.selectIndex.value].id)
        //       .then((onValue) { Get.toNamed(Routes.webPaymentScreen); });
        // } else if (data[paymentController.selectIndex.value].alias.contains("authorize")) {
        //   paymentController.clinicAuthorizeSubmitProcess(data2, data[paymentController.selectIndex.value].id);
        // } else {
        //   paymentController.clinicPaymentConfirmProcess(data2, data[paymentController.selectIndex.value].id)
        //       .then((value) => Get.toNamed(Routes.webPaymentScreen));
        // }
        paymentController
            .clinicMyFatoorahProcess(data2, selected.id)
            .then((_) => Get.toNamed(Routes.webPaymentScreen));
      },
      borderColor: CustomColor.primaryLightColor,
      buttonColor: CustomColor.primaryLightColor,
    );
  }
}
