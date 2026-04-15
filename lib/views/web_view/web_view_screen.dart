import 'package:flutter_inappwebview/flutter_inappwebview.dart';

import '../../../routes/routes.dart';
import '../../utils/basic_screen_imports.dart';
import '../../widgets/appbar/back_button.dart';

class WebViewScreen extends StatelessWidget {
  WebViewScreen({super.key});
  final arguments = Get.arguments as List<String>;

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
                : CustomColor.blackColor,
            leading: BackButtonWidget(
              onTap: () {
                Get.offAllNamed(Routes.bottomNavigationBar);
              },
            ),
            elevation: 0,
            centerTitle: false,
            title: TitleHeading2Widget(
              text: arguments[0],
              color: CustomColor.whiteColor,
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
        body: _bodyWidget(context),
      ),
    );
  }

  InAppWebView _bodyWidget(BuildContext context) {
    return InAppWebView(
      initialUrlRequest: URLRequest(url: WebUri(arguments[1])),
      onWebViewCreated: (InAppWebViewController controller) {},
      onProgressChanged: (InAppWebViewController controller, int progress) {},
      onLoadStop: (controller, url) {
        // Handle page load stop, e.g., hide loading indicator

        if (url.toString().contains('success')) {
          Get.to(() => Routes.bottomNavigationBar);
        }
      },
    );
  }
}
