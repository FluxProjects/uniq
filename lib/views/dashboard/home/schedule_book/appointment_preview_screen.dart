import 'package:uniq/language/language_controller.dart';

import '../../../../backend/utils/custom_loading_api.dart';
import '../../../../controller/navigation/home/home_screen_controller.dart';
import '../../../../controller/payment/payment_controller.dart';
import '../../../../routes/routes.dart';
import '../../../../utils/basic_screen_imports.dart';
import '../../../../widgets/others/custom_back_button.dart';
import '../../../../widgets/others/gradient_background_widget.dart';

class AppointmentPreviewScreen extends StatelessWidget {
  AppointmentPreviewScreen({super.key});

  HomeScreenController get controller => Get.find<HomeScreenController>();
  PaymentController get paymentController =>
      Get.isRegistered<PaymentController>()
          ? Get.find<PaymentController>()
          : Get.put(PaymentController(), permanent: true);

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (pop, value) async {
        Get.offAllNamed(Routes.bottomNavigationBar);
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
            maxLines: 1,
            textOverflow: TextOverflow.ellipsis,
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
                ? CustomLoadingAPI()
                : _buttonWidget(context),
          ),
        ],
      ),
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
        Flexible(
          child: TitleHeading4Widget(
            text: "${Get.find<LanguageController>().getTranslation(text1)} :",
          ),
        ),
        horizontalSpace(Dimensions.widthSize),
        Flexible(
          child: TitleHeading5Widget(
            text: text2,
            textAlign: TextAlign.end,
            maxLines: 2,
            textOverflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Divider _customDividerWidget(BuildContext context) {
    return const Divider(thickness: 1, height: 1);
  }

  Container _checkoutDetailsWidget(BuildContext context) {
    var data2 = controller.checkoutModel!.data;
    return Container(
      padding: EdgeInsets.all(Dimensions.paddingSize * 0.5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(Dimensions.radius),
        border: Border.all(color: CustomColor.primaryLightColor),
      ),
      child: Column(
        children: [
          _parlourWidget(
            context,
            Strings.parlourName.tr,
            controller.selectedParlour?.name ?? Strings.appName,
          ),
          _parlourWidget(
            context,
            Strings.serviceType.tr,
            data2.service.join(','),
          ),
          _parlourWidget(context, Strings.schedule.tr, data2.date),
          _parlourWidget(
            context,
            Strings.amount.tr,
            double.parse(data2.price).toStringAsFixed(2),
          ),
          _parlourWidget(
            context,
            Strings.feesAndCharge.tr,
            double.parse(data2.totalCharge).toStringAsFixed(2),
          ),
          _parlourWidget(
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

  Widget _paymentOptionsWidget(BuildContext context) {
    if (paymentController.paymentGatewaysModel == null) {
      return GridView.count(
        crossAxisCount: 1,
        shrinkWrap: true,
        children: const [],
      );
    }
    var data = paymentController.paymentGatewaysModel!.data.paymentGateway;

    var baseUrl = paymentController.paymentGatewaysModel!.data.imagePath.baseUrl;
    var pathLocation =
        paymentController.paymentGatewaysModel!.data.imagePath.pathLocation;
    var imagePath =
        "${baseUrl.replaceAll(RegExp(r'/$'), '')}/${pathLocation.replaceAll(RegExp(r'^/|/$'), '')}";

    if (data.isEmpty) {
      return Center(
        child: TitleHeading4Widget(
          text: "No payment methods available",
          color: CustomColor.whiteColor,
        ),
      );
    }
    return GridView.builder(
      padding: EdgeInsets.zero,
      shrinkWrap: true,
      physics: const BouncingScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10.0,
        mainAxisSpacing: 10.0,
        childAspectRatio: 18 / 6,
      ),
      itemCount: data.length,
      itemBuilder: (BuildContext context, int index) {
        final gateway = data[index];
        return Obx(
          () => GestureDetector(
            onTap: () {
              paymentController.selectIndex.value = index;
            },
            child: Container(
              padding:
                  EdgeInsets.symmetric(vertical: Dimensions.heightSize * 0.5),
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
                    "$imagePath/${gateway.gateway.image}",
                    height: 35,
                    width: 35,
                  ),
                  horizontalSpace(Dimensions.widthSize * 0.5),
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Flexible(
                          child: TitleHeading5Widget(
                            text: gateway.gateway.name,
                            color: CustomColor.primaryLightColor,
                            fontWeight: FontWeight.bold,
                            maxLines: 1,
                            textOverflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Flexible(
                          child: Text(
                            gateway.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: Dimensions.smallestTextSize,
                              color: CustomColor.whiteColor.withValues(alpha: 0.6),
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
        final selected = data[paymentController.selectIndex.value];
        // if (paymentController.selectIndex.value == data.length) {
        //   // Cash Payment logic
        //   paymentController.cashPaymentProcess(data2);
        // } else if (data[paymentController.selectIndex.value].id == 1) {
        //   paymentController.addMoneyPaypal(data2, data[paymentController.selectIndex.value].id);
        // } else if (data[paymentController.selectIndex.value].alias.contains("paystack")) {
        //   paymentController.paystackConfirmProcess(data2, data[paymentController.selectIndex.value].id)
        //       .then((onValue) { Get.toNamed(Routes.webPaymentScreen); });
        // } else if (data[paymentController.selectIndex.value].alias.contains("authorize")) {
        //   paymentController.authorizeSubmitProcess(data2, data[paymentController.selectIndex.value].id);
        // } else {
        //   paymentController.paymentConfirmProcess(data2, data[paymentController.selectIndex.value].id)
        //       .then((value) => Get.toNamed(Routes.webPaymentScreen));
        // }
        paymentController
            .myFatoorahProcess(data2, selected.id)
            .then((_) => Get.toNamed(Routes.webPaymentScreen));
      },
      borderColor: CustomColor.primaryLightColor,
      buttonColor: CustomColor.primaryLightColor,
    );
  }
}
