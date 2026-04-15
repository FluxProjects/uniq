import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'language/english.dart';
import 'routes/routes.dart';
import 'utils/custom_color.dart';
import 'utils/theme.dart';
import 'backend/utils/maintenance/maintenance_dialog.dart';
import 'language/language_controller.dart';

void main() async {
  // Bypass expired SSL cert for Image.network and all HttpClient usage
  HttpOverrides.global = _TrustAllCertsHttpOverrides();

  // Locking Device Orientation
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: CustomColor.transparentColor, // status bar color
    ),
  );

  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // main app
  runApp(const MyApp());
}

class _TrustAllCertsHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback = (cert, host, port) => true;
  }
}
//

// This widget is the root of your application.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(414, 896),
      builder: (_, child) => GetMaterialApp(
        title: Strings.appName,
        debugShowCheckedModeBanner: false,
        theme: Themes.light,
        darkTheme: Themes.dark,
        themeMode: Themes().theme,
        navigatorKey: Get.key,
        locale: const Locale('en'),
        fallbackLocale: const Locale('en'),
        initialRoute: Routes.splashScreen,
        getPages: Routes.list,
        initialBinding: BindingsBuilder(() {
          Get.put(LanguageController(), permanent: true);
          Get.put(SystemMaintenanceController());
        }),
        builder: (context, widget) {
          ScreenUtil.init(context);
          return Obx(() {
            final langController = Get.find<LanguageController>();
            if (langController.isLoading) {
              return const Scaffold(
                body: Center(child: CircularProgressIndicator()),
              );
            }
            return MediaQuery(
              data: MediaQuery.of(context).copyWith(textScaler: const TextScaler.linear(1.0)),
              child: Directionality(
                textDirection: langController.languageDirection,
                child: PopScope(
                  canPop: false,
                  onPopInvokedWithResult: (didPop, result) async {
                    if (didPop) return;
                    final shouldPop = await _showExitConfirmation(context);
                    if (shouldPop && context.mounted) SystemNavigator.pop();
                  },
                  child: widget!,
                ),
              ),
            );
          });
        },
      ),
    );
  }
}

Future<bool> _showExitConfirmation(BuildContext context) async {
  return await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          backgroundColor: CustomColor.blackColor,
          title: Text(
            'Exit App',
            style: TextStyle(color: CustomColor.primaryLightColor),
          ),
          content: Text(
            'Are you sure you want to exit the app?',
            style: TextStyle(color: CustomColor.whiteColor),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(
                'Cancel',
                style: TextStyle(color: CustomColor.primaryLightColor),
              ),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: Text(
                'Exit',
                style: TextStyle(color: CustomColor.redColor),
              ),
            ),
          ],
        ),
      ) ??
      false;
}
