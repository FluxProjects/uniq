import 'package:get/get.dart';

import 'package:uniq/controller/navigation/home/home_screen_controller.dart';
import 'package:uniq/controller/navigation/home/clinic_home_screen_controller.dart';
import 'package:uniq/views/dashboard/home/parlour_list/parlour_list_screen.dart';
import 'package:uniq/views/dashboard/home/parlour_list/clinic_list_screen.dart';
import 'package:uniq/views/dashboard/home/schedule_book/appointment_preview_screen.dart';
import 'package:uniq/views/dashboard/home/schedule_book/clinic_appointment_preview_screen.dart';
import 'package:uniq/views/dashboard/schedule/schedule_details_screen.dart';
import 'package:uniq/views/dashboard/profile/help_support/help_support_screen.dart';
import 'package:uniq/views/dashboard/home/ai_beauty/ai_beauty_screen.dart';
import 'package:uniq/views/dashboard/home/ai_beauty/skincare_routine_screen.dart';
import 'package:uniq/views/dashboard/home/ai_beauty/makeup_look_generator_screen.dart';
import 'package:uniq/views/dashboard/home/ai_beauty/beauty_coach_screen.dart';
import 'package:uniq/views/dashboard/home/ai_beauty/nail_art_generator_screen.dart';
import 'package:uniq/views/dashboard/home/ai_beauty/skin_analyzer_screen.dart';
import 'package:uniq/views/dashboard/home/ai_beauty/style_recommender_screen.dart';
import 'package:uniq/views/dashboard/home/ai_beauty/ingredient_checker_screen.dart';
import 'package:uniq/views/dashboard/home/ai_beauty/pollution_guard_advisor_screen.dart';
import 'package:uniq/views/dashboard/home/ai_beauty/climate_shield_advisor_screen.dart';
import 'package:uniq/views/pre_home/pre_home_screen.dart';
import 'package:uniq/views/dashboard/home/clinic_home_screen_mobile.dart';
import 'package:uniq/views/dashboard/home/schedule_book/clinic_schedule_book_screen_mobile.dart';
import 'package:uniq/views/dashboard/profile/about_us/about_us_screen.dart';
import 'package:uniq/views/dashboard/profile/terms_policies/terms_policies_screen.dart';
import 'package:uniq/views/web_payment/web_payment_screen.dart';
import 'package:uniq/controller/payment/payment_controller.dart';
import 'package:uniq/controller/payment/clinic_payment_controller.dart';
import 'package:uniq/bindings/splash_screen_binding.dart';
import 'package:uniq/controller/navigation/profile/profile_screen_controller.dart';
import 'package:uniq/routes/routes.dart';
import 'package:uniq/views/auth/sign_in/forgot_password/forgot_password_screen.dart';
import 'package:uniq/views/auth/sign_in/otp_verification/otp_verification_screen.dart';
import 'package:uniq/views/auth/sign_in/reset_password/reset_password_screen.dart';
import 'package:uniq/views/auth/sign_in/sign_in/sign_in_screen.dart';
import 'package:uniq/views/auth/sign_up/email_verification/email_verification_screen.dart';
import 'package:uniq/views/auth/sign_up/sign_up/sign_up_screen.dart';
import 'package:uniq/views/bottom_nav_bar/bottom_navbar.dart';
import 'package:uniq/views/dashboard/home/notification/notification_screen.dart';
import 'package:uniq/views/dashboard/home/schedule_book/schedule_book_screen.dart';
import 'package:uniq/views/dashboard/profile/change_password/change_password_screen.dart';
import 'package:uniq/views/dashboard/profile/edit_profile/edit_profile_screen.dart';
import 'package:uniq/views/onboard_screen/onboard_screen.dart';
import 'package:uniq/views/splash_screen/splash_screen.dart';
import 'package:uniq/views/web_payment/paypal_web_payment_screen.dart';
import 'package:uniq/views/web_view/web_view_screen.dart';


import 'package:uniq/views/welcome/welcome_screen.dart';

import 'package:uniq/views/dashboard/home/gym/gym_home_screen_mobile.dart';
import 'package:uniq/views/dashboard/home/gym/gym_list_screen.dart';
import 'package:uniq/views/dashboard/home/gym/gym_schedule_book_screen_mobile.dart';
import 'package:uniq/views/dashboard/home/gym/gym_appointment_preview_screen.dart';
import 'package:uniq/controller/navigation/home/gym/gym_home_screen_controller.dart';
import 'package:uniq/controller/payment/gym/gym_payment_controller.dart';

import 'package:uniq/views/dashboard/home/paddle/paddle_home_screen_mobile.dart';
import 'package:uniq/views/dashboard/home/paddle/paddle_list_screen.dart';
import 'package:uniq/views/dashboard/home/paddle/paddle_schedule_book_screen_mobile.dart';
import 'package:uniq/views/dashboard/home/paddle/paddle_appointment_preview_screen.dart';
import 'package:uniq/controller/navigation/home/paddle/paddle_home_screen_controller.dart';
import 'package:uniq/controller/payment/paddle/paddle_payment_controller.dart';

class RoutePageList {
  static List<GetPage> get list => [
    GetPage(
      name: Routes.splashScreen,
      page: () => const SplashScreen(),
      binding: SplashBinding(),
    ),
    GetPage(name: Routes.onboardScreen, page: () => OnBoardScreen()),
    GetPage(name: Routes.welComeScreen, page: () => WelcomeScreen()),
    GetPage(name: Routes.signInScreen, page: () => const SignInScreen()),
    GetPage(
      name: Routes.forgotPasswordScreen,
      page: () => const ForgotPasswordScreen(),
    ),
    GetPage(
      name: Routes.otpVerificationScreen,
      page: () => OtpVerificationScreen(),
    ),
    GetPage(
      name: Routes.resetPasswordScreen,
      page: () => const ResetPasswordScreen(),
    ),
    GetPage(name: Routes.signUpScreen, page: () => const SignUpScreen()),
    GetPage(
      name: Routes.emailVerificationScreen,
      page: () => EmailVerificationScreen(),
    ),
    GetPage(name: Routes.preHomeScreen, page: () => const PreHomeScreen()),
    GetPage(name: Routes.bottomNavigationBar, page: () => BottomNavBar()),
    GetPage(
      name: Routes.notificationScreen,
      page: () => const NotificationScreen(),
    ),
    GetPage(
      name: Routes.scheduleBookScreen,
      page: () => const ScheduleBookScreen(),
    ),
    GetPage(
      name: Routes.editProfileScreen,
      page: () => const EditProfileScreen(),
      binding: BindingsBuilder(() {
        if (!Get.isRegistered<ProfileScreenController>()) {
          Get.put(ProfileScreenController(), permanent: true);
        }
      }),
    ),
    GetPage(
      name: Routes.changePasswordScreen,
      page: () => const ChangePasswordScreen(),
    ),
    GetPage(
      name: Routes.parlourListScreen,
      page: () => const ParlourListScreen(),
      binding: BindingsBuilder(() {
        if (!Get.isRegistered<HomeScreenController>()) {
          Get.put(HomeScreenController(), permanent: true);
        }
      }),
    ),
    GetPage(
      name: Routes.appointmentPreviewScreen,
      page: () => AppointmentPreviewScreen(),
      binding: BindingsBuilder(() {
        if (!Get.isRegistered<PaymentController>()) {
          Get.put(PaymentController(), permanent: true);
        }
      }),
    ),
    GetPage(name: Routes.webPaymentScreen, page: () => WebPaymentScreen()),
    GetPage(name: Routes.webViewScreen, page: () => WebViewScreen()),
    GetPage(
      name: Routes.paypalWebPaymentScreen,
      page: () => PaypalWebPaymentScreen(),
    ),
    GetPage(
      name: Routes.scheduleDetailsScreen,
      page: () => ScheduleDetailsScreen(),
    ),
    GetPage(name: Routes.helpSupportScreen, page: () => HelpSupportScreen()),
    GetPage(name: Routes.aiBeautyToolsScreen, page: () => AIBeautyScreen()),
    GetPage(
      name: Routes.skincareRoutineScreen,
      page: () => SkincareRoutineScreen(),
    ),
    GetPage(
      name: Routes.makeupLookGeneratorScreen,
      page: () => const MakeupLookGeneratorScreen(),
    ),
    GetPage(
      name: Routes.beautyCoachScreen,
      page: () => const BeautyCoachScreen(),
    ),
    GetPage(
      name: Routes.nailArtGeneratorScreen,
      page: () => const NailArtGeneratorScreen(),
    ),
    GetPage(name: Routes.skinAnalyzerScreen, page: () => SkinAnalyzerScreen()),
    GetPage(
      name: Routes.styleRecommenderScreen,
      page: () => StyleRecommenderScreen(),
    ),
    GetPage(
      name: Routes.ingredientCheckerScreen,
      page: () => IngredientCheckerScreen(),
    ),
    GetPage(
      name: Routes.pollutionGuardAdvisorScreen,
      page: () => PollutionGuardAdvisorScreen(),
    ),
    GetPage(
      name: Routes.climateShieldAdvisorScreen,
      page: () => ClimateShieldAdvisorScreen(),
    ),
    GetPage(
      name: Routes.clinicHomeScreen,
      page: () => ClinicHomeScreenMobile(),
    ),
    GetPage(
      name: Routes.clinicListScreen,
      page: () => const ClinicListScreen(),
      binding: BindingsBuilder(() {
        if (!Get.isRegistered<ClinicHomeScreenController>()) {
          Get.put(ClinicHomeScreenController(), permanent: true);
        }
      }),
    ),
    GetPage(
      name: Routes.clinicScheduleBookScreen,
      page: () => ClinicScheduleBookScreenMobile(),
    ),
    GetPage(
      name: Routes.clinicAppointmentPreviewScreen,
      page: () => ClinicAppointmentPreviewScreen(),
      binding: BindingsBuilder(() {
        if (!Get.isRegistered<ClinicPaymentController>()) {
          Get.put(ClinicPaymentController(), permanent: true);
        }
      }),
    ),

    // Gym routes
    GetPage(
      name: Routes.gymHomeScreen,
      page: () => GymHomeScreenMobile(),
    ),
    GetPage(
      name: Routes.gymListScreen,
      page: () => const GymListScreen(),
      binding: BindingsBuilder(() {
        if (!Get.isRegistered<GymHomeScreenController>()) {
          Get.put(GymHomeScreenController(), permanent: true);
        }
      }),
    ),
    GetPage(
      name: Routes.gymScheduleBookScreen,
      page: () => GymScheduleBookScreenMobile(),
    ),
    GetPage(
      name: Routes.gymAppointmentPreviewScreen,
      page: () => GymAppointmentPreviewScreen(),
      binding: BindingsBuilder(() {
        if (!Get.isRegistered<GymPaymentController>()) {
          Get.put(GymPaymentController(), permanent: true);
        }
      }),
    ),

    // Paddle routes
    GetPage(
      name: Routes.paddleHomeScreen,
      page: () => PaddleHomeScreenMobile(),
    ),
    GetPage(
      name: Routes.paddleListScreen,
      page: () => const PaddleListScreen(),
      binding: BindingsBuilder(() {
        if (!Get.isRegistered<PaddleHomeScreenController>()) {
          Get.put(PaddleHomeScreenController(), permanent: true);
        }
      }),
    ),
    GetPage(
      name: Routes.paddleScheduleBookScreen,
      page: () => PaddleScheduleBookScreenMobile(),
    ),
    GetPage(
      name: Routes.paddleAppointmentPreviewScreen,
      page: () => PaddleAppointmentPreviewScreen(),
      binding: BindingsBuilder(() {
        if (!Get.isRegistered<PaddlePaymentController>()) {
          Get.put(PaddlePaymentController(), permanent: true);
        }
      }),
    ),
    GetPage(name: Routes.aboutUsScreen, page: () => const AboutUsScreen()),
    GetPage(
      name: Routes.termsPoliciesScreen,
      page: () => const TermsPoliciesScreen(),
    ),
  ];
}
