import '../../extensions/custom_extensions.dart';

class ApiEndpoint {
  static const String mainDomain = "https://uniq.qa";
  static const String baseUrl = "$mainDomain/api";

  static String loginURL = '/v1/login'.addBaseURl();
  static String basicSettingsURL = '/v1/basic-settings'.addBaseURl();
  static String countryListURL = '/v1/country-list'.addBaseURl();
  static String registerURL = '/v1/register'.addBaseURl();
  static String registerOtpVerifyURL = '/v1/user/verify/code'.addBaseURl();
  static String registerOtpResendURL = '/v1/user/resend/code'.addBaseURl();
  static String forgetPasswordOtpResendURL =
      '/v1/password/forgot/resend/code?token='.addBaseURl();
  static String userRegisterOtpVerifyURL =
      '/v1/password/forgot/verify/code?token='.addBaseURl();
  static String userForgotPasswordSendOtpURL = '/v1/password/forgot/find/user'
      .addBaseURl();

  static String resetPasswordURL = '/v1/password/forgot/reset?'.addBaseURl();
  static String logOutURL = '/v1/user/logout'.addBaseURl();
  static String profileUpdateURL = '/v1/user/profile/info/update'.addBaseURl();

  ///profile
  static String profileInfoGetURL = '/v1/user/profile/info'.addBaseURl();
  static String passwordUpdateURL = '/v1/user/profile/password/update'
      .addBaseURl();

  ///dashboard
  static String parlourListURL = '/v1/parlour-list'.addBaseURl();
  static String parlourDetailsURL = '/v1/parlour-details'
      .addBaseURl(); // Add /{slug} when calling
  static String clinicListURL = '/v1/clinic-list'.addBaseURl();
  static String clinicDetailsURL = '/v1/clinic-details'
      .addBaseURl(); // Add /{slug} when calling
  static String bookingListURL = '/v1/user/my-booking/'.addBaseURl();
  static String clinicBookingListURL = '/v1/user/clinic-booking/'.addBaseURl();
  static String notificationListURL = '/v1/user/notification'.addBaseURl();
  static String parlourServiceURL = '/v1/schedule-service'.addBaseURl();
  static String clinicServiceURL = '/v1/clinic-schedule-service'.addBaseURl();
  static String searchParlourURL = '/v1/search-parlour'.addBaseURl();
  static String searchClinicURL = '/v1/search-clinic'.addBaseURl();
  static String checkScheduleURL = '/v1/check-schedule'.addBaseURl();
  static String checkClinicScheduleURL = '/v1/check-clinic-schedule'
      .addBaseURl();
  static String parlourCheckoutURL = '/v1/user/parlour-booking/checkout'
      .addBaseURl();
  static String clinicCheckoutURL = '/v1/user/clinic-booking/checkout'
      .addBaseURl();

  ///payment method url
  static String paymentMethodURL = "/v1/user/parlour-booking/payment-method"
      .addBaseURl();
  static String clinicPaymentMethodURL =
      "/v1/user/clinic-booking/payment-method".addBaseURl();

  static String paymentConfirmURL = "/v1/user/parlour-booking/confirm"
      .addBaseURl();
  static String clinicPaymentConfirmURL = "/v1/user/clinic-booking/confirm"
      .addBaseURl();
  static String languageURL = "/v1/language".addBaseURl();

  // Services Data Process
  static String servicesURL = "/v1/parlour/categories".addBaseURl();
  static String clinicServicesURL = "/v1/clinic/categories".addBaseURl();
  static String parlourListByCategoryURL = "/v1/parlour/list-by-category"
      .addBaseURl();
  static String clinicListByCategoryURL = "/v1/clinic/list-by-category"
      .addBaseURl();
  static String deleteAccountURL = "/v1/user/profile/delete-profile"
      .addBaseURl();

  // Authorize
  static String authorizeConfirm =
      "/v1/user/parlour-booking/authorize-payment-submit".addBaseURl();
static String clinicAuthorizeConfirm =
      "/v1/user/clinic-booking/authorize-payment-submit".addBaseURl();

  // Gym endpoints
  static String gymListURL = '/v1/gym-list'.addBaseURl();
  static String gymDetailsURL = '/v1/gym-details'.addBaseURl(); // /{slug}
  static String gymServiceURL = '/v1/gym-schedule-service'.addBaseURl();
  static String searchGymURL = '/v1/search-gym'.addBaseURl();
  static String checkGymScheduleURL = '/v1/check-gym-schedule'.addBaseURl();
  static String gymCheckoutURL = '/v1/user/gym-booking/checkout'.addBaseURl();
  static String gymPaymentMethodURL = "/v1/user/gym-booking/payment-method".addBaseURl();
  static String gymPaymentConfirmURL = "/v1/user/gym-booking/confirm".addBaseURl();
  static String gymAuthorizeConfirm = "/v1/user/gym-booking/authorize-payment-submit".addBaseURl();
  static String gymServicesURL = "/v1/gym/categories".addBaseURl();
  static String gymListByCategoryURL = "/v1/gym/list-by-category".addBaseURl();

  // Paddle endpoints
  static String paddleListURL = '/v1/paddle-list'.addBaseURl();
  static String paddleDetailsURL = '/v1/paddle-details'.addBaseURl(); // /{slug}
  static String paddleServiceURL = '/v1/paddle-schedule-service'.addBaseURl();
  static String searchPaddleURL = '/v1/search-paddle'.addBaseURl();
  static String checkPaddleScheduleURL = '/v1/check-paddle-schedule'.addBaseURl();
  static String paddleCheckoutURL = '/v1/user/paddle-booking/checkout'.addBaseURl();
  static String paddlePaymentMethodURL = "/v1/user/paddle-booking/payment-method".addBaseURl();
  static String paddlePaymentConfirmURL = "/v1/user/paddle-booking/confirm".addBaseURl();
  static String paddleAuthorizeConfirm = "/v1/user/paddle-booking/authorize-payment-submit".addBaseURl();
  static String paddleServicesURL = "/v1/paddle/categories".addBaseURl();
  static String paddleListByCategoryURL = "/v1/paddle/list-by-category".addBaseURl();

  // MyFatoorah
  static String myFatoorahConfirmURL =
      "/v1/user/parlour-booking/confirm".addBaseURl();
  static String clinicMyFatoorahConfirmURL =
      "/v1/user/clinic-booking/confirm".addBaseURl();
}
