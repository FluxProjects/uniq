import 'package:flutter_inappwebview/flutter_inappwebview.dart';

import '../../../routes/routes.dart';
import '../../backend/utils/custom_loading_api.dart';
import '../../controller/payment/payment_controller.dart';
import '../../utils/basic_screen_imports.dart';
import '../../widgets/appbar/back_button.dart';
import '../congratulation/congratulation_screen.dart';
import '../../controller/booking_notification/booking_controller.dart';

// ignore: must_be_immutable
class WebPaymentScreen extends StatelessWidget {
  WebPaymentScreen({super.key});
  final controller = Get.put(PaymentController());
  late InAppWebViewController webViewController;
  final ValueNotifier<bool> isLoading = ValueNotifier<bool>(true);
  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (pop, value) async {
        Get.offAllNamed(Routes.bottomNavigationBar);
      },
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(50.0),
          child: AppBar(
            backgroundColor: Get.isDarkMode
                ? CustomColor.whiteColor
                : CustomColor.whiteColor,
            leading: BackButtonWidget(
              onTap: () {
                Get.offAllNamed(Routes.bottomNavigationBar);
              },
            ),
            elevation: 0,
            centerTitle: false,
            title: TitleHeading2Widget(
              text: controller.paymentName.value,
              color: CustomColor.blackColor,
            ),
            actions: [
              IconButton(
                onPressed: () {
                  Get.offAllNamed(Routes.bottomNavigationBar);
                },
                icon: Icon(
                  Icons.home,
                  size: 30.sp,
                  color: Get.isDarkMode
                      ? CustomColor.primaryLightColor
                      : CustomColor.primaryLightColor,
                ),
              ),
            ],
          ),
        ),
        body: Obx(
          () => controller.isLoading
              ? const CustomLoadingAPI()
              : _bodyWidget(context),
        ),
      ),
    );
  }

  Stack _bodyWidget(BuildContext context) {
    return Stack(
      children: [
        InAppWebView(
          initialUrlRequest: URLRequest(
            url: WebUri(controller.paymentURL.value),
          ),
          onWebViewCreated: (controller) {
            webViewController = controller;
            controller.addJavaScriptHandler(
              handlerName: 'jsHandler',
              callback: (args) {
                // Handle JavaScript messages from WebView
              },
            );
          },
          onLoadStart: (controller, url) {
            isLoading.value = true;
            if (url.toString().contains('success/response') ||
                url.toString().contains('complete') ||
                url.toString().contains('sslcommerz/success') ||
                url.toString().contains('stripe/payment/success/')) {
              debugPrint("Onload start success");
            }
            debugPrint(url.toString());
          },
          onProgressChanged:
              (InAppWebViewController controller, int progress) {},
          onLoadStop: (controller, url) {
            debugPrint(url.toString());
            isLoading.value = false;
            // Handle page load stop, e.g., hide loading indicator

            if (url.toString().contains('success/response') ||
                url.toString().contains('complete') ||
                url.toString().contains('status=successful') ||
                url.toString().contains('paystack/pay/callback') ||
                url.toString().contains('sslcommerz/success') ||
                url.toString().contains('myfatoorah/success') ||
                url.toString().contains('stripe/payment/success/')) {
              debugPrint("🥎🥎 Success 🥎🥎");
              if (Get.isRegistered<BookingController>()) {
                Get.find<BookingController>().getParlourListProcess();
                Get.find<BookingController>().getClinicBookingListProcess();
              }
              Get.to(
                () => const CongratulationScreen(
                  title: Strings.congratulation,
                  subTitle: Strings.successPayment,
                  route: Routes.bottomNavigationBar,
                ),
              );
            }
          },
        ),
        ValueListenableBuilder<bool>(
          valueListenable: isLoading,
          builder: (context, isLoading, _) {
            return isLoading
                ? const Center(child: CustomLoadingAPI())
                : const SizedBox.shrink();
          },
        ),
      ],
    );
  }
}
