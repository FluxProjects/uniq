import 'package:flutter_inappwebview/flutter_inappwebview.dart';

import '../../../routes/routes.dart';
import '../../backend/utils/custom_loading_api.dart';
import '../../controller/payment/payment_controller.dart';
import '../../utils/basic_screen_imports.dart';
import '../../widgets/appbar/back_button.dart';
import '../congratulation/congratulation_screen.dart';
import '../../controller/booking_notification/booking_controller.dart';

// ignore: must_be_immutable
class PaypalWebPaymentScreen extends StatelessWidget {
  PaypalWebPaymentScreen({super.key});
  final controller = Get.find<PaymentController>();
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
            leading: BackButtonWidget(
              onTap: () {
                Get.offAllNamed(Routes.bottomNavigationBar);
              },
            ),
            elevation: 0,
            centerTitle: false,
            title: TitleHeading2Widget(
              text: Strings.paypal.tr,
              color: CustomColor.blackColor,
            ),
            actions: [
              IconButton(
                onPressed: () {
                  Get.offAllNamed(Routes.bottomNavigationBar);
                },
                icon: Icon(
                  Icons.home,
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
            if (url.toString().contains('success') ||
                url.toString().contains('success/response') ||
                url.toString().contains('complete') ||
                url.toString().contains('sslcommerz/success') ||
                url.toString().contains('stripe/payment/success/')) {
              debugPrint("Onload start success");
            }
            debugPrint(url.toString());
          },
          initialUrlRequest: URLRequest(
            url: WebUri(controller.paymentURL.value),
          ),
          onProgressChanged:
              (InAppWebViewController controller, int progress) {},
          onLoadStop: (controller, url) {
            // Handle page load stop, e.g., hide loading indicator
            isLoading.value = false;
            final urlStr = url.toString();
            if (urlStr.contains('paypal/payment/success') ||
                urlStr.contains('success/response') ||
                urlStr.contains('sslcommerz/success') ||
                urlStr.contains('stripe/payment/success/')) {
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
