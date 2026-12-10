import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:uniq/backend/local_storage/local_storage.dart';
import 'package:uniq/backend/model/booking_and_notification/booking_model.dart'
    as booking_model;
import 'package:uniq/backend/model/clinic/check_clinic_schedule_model.dart';
import 'package:uniq/backend/model/clinic/clinic_checkout_model.dart'
    as clinic_checkout;
import 'package:uniq/backend/model/clinic/clinic_list_model.dart'
    as clinic_list;
import 'package:uniq/backend/model/clinic/clinic_schedule_service_model.dart';
import 'package:uniq/backend/model/clinic/clinic_services_data_model.dart'
    as clinic_services;
import 'package:uniq/backend/model/clinic/search_clinic_model.dart';
import 'package:uniq/backend/model/check_schedule_model.dart';
import 'package:uniq/backend/model/gym/check_gym_schedule_model.dart';
import 'package:uniq/backend/model/gym/gym_checkout_model.dart' as gym_checkout;
import 'package:uniq/backend/model/gym/gym_list_model.dart' as gym_list;
import 'package:uniq/backend/model/gym/gym_schedule_service_model.dart';
import 'package:uniq/backend/model/gym/gym_services_data_model.dart'
    as gym_services;
import 'package:uniq/backend/model/gym/search_gym_model.dart';
import 'package:uniq/backend/model/home/parlour_checkout_model.dart'
    as parlour_checkout;
import 'package:uniq/backend/model/home/parlour_list_model.dart'
    as parlour_list;
import 'package:uniq/backend/model/home/schedule_service_model.dart';
import 'package:uniq/backend/model/home/search_parlour_model.dart';
import 'package:uniq/backend/model/home/services_data_model.dart'
    as parlour_services;
import 'package:uniq/backend/model/paddle/check_paddle_schedule_model.dart';
import 'package:uniq/backend/model/paddle/paddle_checkout_model.dart'
    as paddle_checkout;
import 'package:uniq/backend/model/paddle/paddle_list_model.dart'
    as paddle_list;
import 'package:uniq/backend/model/paddle/paddle_schedule_service_model.dart';
import 'package:uniq/backend/model/paddle/paddle_services_data_model.dart'
    as paddle_services;
import 'package:uniq/backend/model/paddle/search_paddle_model.dart';
import 'package:uniq/backend/model/payment/payment_gateways_model.dart'
    as payment_gateways;
import 'package:uniq/backend/model/profile/profile_info_model.dart'
    as profile_model;
import 'package:uniq/controller/booking_notification/booking_controller.dart';
import 'package:uniq/controller/navigation/bottom_navbar_controller.dart';
import 'package:uniq/controller/navigation/home/clinic_home_screen_controller.dart';
import 'package:uniq/controller/navigation/home/gym/gym_home_screen_controller.dart';
import 'package:uniq/controller/navigation/home/home_screen_controller.dart';
import 'package:uniq/controller/navigation/home/paddle/paddle_home_screen_controller.dart';
import 'package:uniq/controller/navigation/profile/profile_screen_controller.dart';
import 'package:uniq/controller/payment/clinic_payment_controller.dart';
import 'package:uniq/controller/payment/gym/gym_payment_controller.dart';
import 'package:uniq/controller/payment/paddle/paddle_payment_controller.dart';
import 'package:uniq/controller/payment/payment_controller.dart';
import 'package:uniq/language/language_controller.dart';
import 'package:uniq/language/language_model.dart';
import 'package:uniq/model/schedule_book/schedule_book_model.dart';
import 'package:uniq/routes/routes.dart';
import 'package:uniq/utils/theme.dart';
import 'package:uniq/views/auth/sign_in/otp_verification/otp_verification_screen_mobile.dart';
import 'package:uniq/views/auth/sign_in/reset_password/reset_password_screen_mobile.dart';
import 'package:uniq/views/bottom_nav_bar/bottom_navbar.dart';
import 'package:uniq/views/congratulation/congratulation_screen.dart';
import 'package:uniq/views/dashboard/home/ai_beauty/ai_beauty_screen.dart';
import 'package:uniq/views/dashboard/home/ai_beauty/ingredient_checker_screen.dart';
import 'package:uniq/views/dashboard/home/ai_beauty/pollution_guard_advisor_screen.dart';
import 'package:uniq/views/dashboard/home/ai_beauty/skin_analyzer_screen.dart';
import 'package:uniq/views/dashboard/home/ai_beauty/skincare_routine_screen.dart';
import 'package:uniq/views/dashboard/home/ai_beauty/style_recommender_screen.dart';
import 'package:uniq/views/dashboard/home/clinic_home_screen_mobile.dart';
import 'package:uniq/views/dashboard/home/gym/gym_appointment_preview_screen.dart';
import 'package:uniq/views/dashboard/home/gym/gym_home_screen_mobile.dart';
import 'package:uniq/views/dashboard/home/gym/gym_list_screen.dart';
import 'package:uniq/views/dashboard/home/gym/gym_schedule_book_screen_mobile.dart';
import 'package:uniq/views/dashboard/home/paddle/paddle_appointment_preview_screen.dart';
import 'package:uniq/views/dashboard/home/paddle/paddle_home_screen_mobile.dart';
import 'package:uniq/views/dashboard/home/paddle/paddle_list_screen.dart';
import 'package:uniq/views/dashboard/home/paddle/paddle_schedule_book_screen_mobile.dart';
import 'package:uniq/views/dashboard/home/parlour_list/clinic_list_screen.dart';
import 'package:uniq/views/dashboard/home/parlour_list/parlour_list_screen.dart';
import 'package:uniq/views/dashboard/home/schedule_book/appointment_preview_screen.dart';
import 'package:uniq/views/dashboard/home/schedule_book/clinic_appointment_preview_screen.dart';
import 'package:uniq/views/dashboard/home/schedule_book/clinic_schedule_book_screen_mobile.dart';
import 'package:uniq/views/dashboard/home/schedule_book/schedule_book_screen_mobile.dart';
import 'package:uniq/views/dashboard/profile/profile_screen/profile_screen_dart.dart';
import 'package:uniq/views/pre_home/pre_home_screen_mobile.dart';
import 'package:uniq/widgets/drawer/drawer_widget.dart';
import 'package:uniq/widgets/notification_card.dart';

// 1x1 transparent PNG
final Uint8List _kTransparentPng = Uint8List.fromList(<int>[
  0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A, //
  0x00, 0x00, 0x00, 0x0D, 0x49, 0x48, 0x44, 0x52, //
  0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x01, //
  0x08, 0x06, 0x00, 0x00, 0x00, 0x1F, 0x15, 0xC4, //
  0x89, 0x00, 0x00, 0x00, 0x0A, 0x49, 0x44, 0x41, //
  0x54, 0x78, 0x9C, 0x63, 0x00, 0x01, 0x00, 0x00, //
  0x05, 0x00, 0x01, 0x0D, 0x0A, 0x2D, 0xB4, 0x00, //
  0x00, 0x00, 0x00, 0x49, 0x45, 0x4E, 0x44, 0xAE, //
  0x42, 0x60, 0x82, //
]);

class _TestHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) => _FakeHttpClient();
}

class _FakeHttpClient implements HttpClient {
  @override
  bool autoUncompress = true;

  @override
  Duration? connectionTimeout;

  @override
  Duration idleTimeout = const Duration(seconds: 15);

  @override
  int? maxConnectionsPerHost;

  @override
  String? userAgent;

  @override
  Future<HttpClientRequest> getUrl(Uri url) async => _FakeHttpClientRequest();

  @override
  Future<HttpClientRequest> openUrl(String method, Uri url) async =>
      _FakeHttpClientRequest();

  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

class _FakeHttpClientRequest implements HttpClientRequest {
  @override
  final HttpHeaders headers = _FakeHttpHeaders();

  @override
  Future<HttpClientResponse> close() async => _FakeHttpClientResponse();

  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

class _FakeHttpClientResponse extends Stream<List<int>>
    implements HttpClientResponse {
  @override
  int get statusCode => 200;

  @override
  int get contentLength => _kTransparentPng.length;

  @override
  HttpClientResponseCompressionState get compressionState =>
      HttpClientResponseCompressionState.notCompressed;

  @override
  StreamSubscription<List<int>> listen(
    void Function(List<int> event)? onData, {
    Function? onError,
    void Function()? onDone,
    bool? cancelOnError,
  }) {
    return Stream<List<int>>.fromIterable(<List<int>>[_kTransparentPng])
        .listen(
          onData,
          onError: onError,
          onDone: onDone,
          cancelOnError: cancelOnError,
        );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

class _FakeHttpHeaders implements HttpHeaders {
  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

class _FakeLanguageController extends LanguageController {
  @override
  void onInit() {
    languages = [
      Language(
        name: 'English',
        code: 'en',
        dir: 'ltr',
        status: true,
        translateKeyValues: {
          'appLSlogan': 'Luxury Beauty & Lifestyle Experiences',
          'appLHomeAppbarWelcomeText':
              'Discover top-rated beauty salons, clinics & lifestyle spots near you',
          'appLServiceItem': 'Service Items',
          'appLHome': 'Home',
          'appLFind': 'Find',
          'appLProfile': 'Profile',
          'appLPrice': 'Price',
          'appLMessage': 'Message',
          'appLOptional': 'Optional',
          'appLServiceSelect': 'Select Service',
          'appLSelectDate': 'Select Date',
          'appLAvailableSlot': 'Available Slots',
          'appLBookAppointment': 'Book Appointment',
          'appLAppointmentPreview': 'Appointment Preview',
          'appLParlourName': 'Salon Name',
          'appLServiceType': 'Service Type',
          'appLSchedule': 'Schedule',
          'appLAmount': 'Amount',
          'appLFeesAndCharge': 'Fees & Charges',
          'appLTotalPayableAmount': 'Total Payable Amount',
          'appLSelectPaymentMethod': 'Select Payment Method',
          'appLPayment': 'Pay Now',
          'appLNoDataFound': 'No Data Found',
          'appLEditProfile': 'Edit Profile',
          'appLChangePassword': 'Change Password',
          'appLHelpSupport': 'Help & Support',
          'appLSignOut': 'Sign Out',
          'appLAboutUs': 'About Us',
          'appLContactUs': 'Contact Us',
          'appLTermsAndPolicies': 'Terms & Policies',
          'appLSelectLanguage': 'Select Language',
          'appLResetPassword': 'Reset Password',
          'appLIdentityVerification':
              'Your identity has been verified. Set your new password below.',
          'appLNewPassword': 'New Password',
          'appLConfirmNewPassword': 'Confirm New Password',
          'appLOkay': 'Okay',
        },
      ),
    ];
    selectedLanguage.value = 'en';
    defLangKey.value = 'en';
    isLoadingValue.value = false;
  }
}

class _FakeProfileController extends ProfileScreenController {
  late final profile_model.ProfileInfoModel _fakeInfo =
      profile_model.ProfileInfoModel(
        message: profile_model.Message(success: ['ok']),
        type: 'success',
        data: profile_model.Data(
          instructions: profile_model.Instructions(kycVerified: ''),
          userInfo: profile_model.UserInfo(
            id: 1,
            firstname: 'Alexandra',
            lastname: 'Montgomery-Fitzwilliam',
            username: 'alexandra_uniq',
            email: 'alexandra@example.com',
            mobileCode: '+974',
            mobile: '12345678',
            image: '',
            kycVerified: 1,
            dateOfBirth: '',
            country: 'Qatar',
            city: 'Doha',
            state: 'Doha',
            zip: '00000',
            address: 'West Bay Tower',
            kyc: profile_model.Kyc(data: [], rejectReason: ''),
          ),
          imagePaths: profile_model.ImagePaths(
            baseUrl: 'https://example.com',
            pathLocation: 'uploads',
            defaultImage: 'default.png',
          ),
          countries: [],
        ),
      );

  @override
  void onInit() {}

  @override
  bool get isLoading => false;

  @override
  profile_model.ProfileInfoModel get profileInfoModel => _fakeInfo;
}

class _FakeHomeScreenController extends HomeScreenController {
  late final parlour_list.ParlourListModel _fakeParlourList =
      parlour_list.ParlourListModel(
        message: parlour_list.Message(success: ['ok']),
        type: 'success',
        data: parlour_list.Data(
          area: [],
          parlourImagePath: parlour_list.ParlourImagePath(
            baseUrl: 'https://example.com',
            pathLocation: 'parlours',
            defaultImage: 'default.png',
          ),
          parlourList: [
            parlour_list.ParlourList(
              id: 1,
              areaId: 1,
              slug: 'glam-studio',
              name: 'Royal Luxury Bridal Makeup & Beauty Studio Doha',
              managerName: 'Maya',
              experience: '12',
              speciality:
                  'Bridal Makeup & Contouring, Luxury Hair Styling, Eyelash Extensions',
              contact: '+97444123456',
              address: 'Pearl Qatar Marina Gate 4, Doha',
              offDays: 'Friday',
              numberOfDates: 30,
              image: 'salon.jpg',
              status: 1,
              createdAt: DateTime(2026),
              distance: '12.4 km away from current location',
            ),
          ],
        ),
      );

  late final parlour_checkout.CheckoutModel _fakeCheckout =
      parlour_checkout.CheckoutModel(
        message: parlour_checkout.Message(success: ['ok']),
        type: 'success',
        data: parlour_checkout.Data(
          price: '350.00',
          date: '15 December, 2026',
          message: '',
          service: ['Bridal Makeup Package', 'Luxury Hair Blowout'],
          slug: 'checkout-1',
          userId: 1,
          parlourId: 1,
          scheduleId: 1,
          totalCharge: '15.00',
          payablePrice: '365.00',
          status: 1,
          serialNumber: 101,
          updatedAt: DateTime(2026),
          createdAt: DateTime(2026),
          id: 1,
        ),
      );

  @override
  void onInit() {
    serviceList.assignAll([
      parlour_services.Item(
        id: '1',
        title: 'Makeup & Bridal',
        heading: '',
        slug: 'makeup',
        image: '',
      ),
      parlour_services.Item(
        id: '2',
        title: 'Hair Treatment & Styling',
        heading: '',
        slug: 'hair',
        image: '',
      ),
      parlour_services.Item(
        id: '3',
        title: 'Manicure & Pedicure Spa',
        heading: '',
        slug: 'nails',
        image: '',
      ),
      parlour_services.Item(
        id: '4',
        title: 'Facial & Skin Rejuvenation',
        heading: '',
        slug: 'facial',
        image: '',
      ),
    ]);
    isFilteredByService.value = true;
    selectedServiceName = 'Bridal Makeup & Styling';
    filteredParlours.assignAll(_fakeParlourList.data.parlourList);
    type.assignAll([
      ScheduleBookModel(type: 'Signature Bridal Makeup', price: '450'),
      ScheduleBookModel(type: 'Glam Evening Look', price: '250'),
    ]);
    availableSlot.assignAll(['10:00 - 11:00', '14:00 - 15:00']);
  }

  @override
  bool get isLoading => false;
  @override
  bool get isServiceDataLoading => false;
  @override
  bool get isServiceLoading => false;
  @override
  bool get isUpdateLoading => false;
  @override
  bool get isCheckoutLoading => false;
  @override
  parlour_list.ParlourListModel? get parlourListModel => _fakeParlourList;
  @override
  parlour_checkout.CheckoutModel? get checkoutModel => _fakeCheckout;

  @override
  Future<parlour_list.ParlourListModel?> getParlourListProcess() async =>
      _fakeParlourList;
  @override
  Future<ScheduleAndServiceModel?> getScheduleAndServiceProcess() async => null;
  @override
  Future<parlour_services.ServicesDataModel?> getServiceData() async => null;
  @override
  Future<SearchParlourModel?> searchParlourProcess() async => null;
  @override
  Future<CheckScheduleModel?> checkScheduleProcess(String date) async => null;
}

class _FakeClinicHomeController extends ClinicHomeScreenController {
  late final clinic_list.ClinicListModel _fakeClinicList =
      clinic_list.ClinicListModel(
        message: clinic_list.Message(success: ['ok']),
        type: 'success',
        data: clinic_list.Data(
          area: [],
          clinicImagePath: clinic_list.ClinicImagePath(
            baseUrl: 'https://example.com',
            pathLocation: 'clinics',
            defaultImage: 'default.png',
          ),
          clinicList: [
            clinic_list.ClinicList(
              id: 1,
              areaId: 1,
              slug: 'derma-clinic',
              name: 'Aesthetic Dermatology & Laser Medical Center',
              managerName: 'Dr. Noor',
              experience: '10',
              speciality:
                  'Laser Dermatology, Anti-Aging Aesthetics, Skin Rejuvenation',
              contact: '+97444123456',
              address: 'Lusail Medical Plaza',
              offDays: 'Friday',
              numberOfDates: 30,
              image: 'clinic.jpg',
              status: 1,
              createdAt: DateTime(2026),
              distance: '8.2 km away',
            ),
          ],
        ),
      );

  late final clinic_checkout.ClinicCheckoutModel _fakeCheckout =
      clinic_checkout.ClinicCheckoutModel(
        message: clinic_checkout.Message(success: ['ok']),
        type: 'success',
        data: clinic_checkout.Data(
          price: '500.00',
          date: '16 December, 2026',
          message: '',
          service: ['Laser Consultation'],
          slug: 'clinic-1',
          userId: 1,
          clinicId: 1,
          scheduleId: 1,
          totalCharge: '25.00',
          payablePrice: '525.00',
          status: 1,
          serialNumber: 12,
          updatedAt: DateTime(2026),
          createdAt: DateTime(2026),
          id: 1,
        ),
      );

  @override
  void onInit() {
    serviceList.assignAll([
      clinic_services.Item(
        id: '1',
        title: 'Laser Dermatology',
        heading: '',
        slug: 'laser',
        image: '',
      ),
      clinic_services.Item(
        id: '2',
        title: 'Dental Aesthetics',
        heading: '',
        slug: 'dental',
        image: '',
      ),
    ]);
    isFilteredByService.value = true;
    selectedServiceName = 'Laser Dermatology & Aesthetics';
    filteredClinics.assignAll(_fakeClinicList.data.clinicList);
    type.assignAll([
      ScheduleBookModel(type: 'Full Face Laser Consultation', price: '500'),
    ]);
    availableSlot.assignAll(['11:00 - 12:00']);
  }

  @override
  bool get isLoading => false;
  @override
  bool get isServiceDataLoading => false;
  @override
  bool get isServiceLoading => false;
  @override
  bool get isUpdateLoading => false;
  @override
  bool get isCheckoutLoading => false;
  @override
  clinic_list.ClinicListModel? get clinicListModel => _fakeClinicList;
  @override
  clinic_checkout.ClinicCheckoutModel? get checkoutModel => _fakeCheckout;

  @override
  Future<clinic_list.ClinicListModel?> getClinicListProcess() async =>
      _fakeClinicList;
  @override
  Future<ClinicScheduleServiceModel?>
  getClinicScheduleAndServiceProcess() async => null;
  @override
  Future<clinic_services.ClinicServicesDataModel?>
  getClinicServiceData() async => null;
  @override
  Future<SearchClinicModel?> searchClinicProcess() async => null;
  @override
  Future<CheckClinicScheduleModel?> checkClinicScheduleProcess(
    String date,
  ) async => null;
}

class _FakeGymHomeController extends GymHomeScreenController {
  late final gym_list.GymListModel _fakeGymList = gym_list.GymListModel(
    message: gym_list.Message(success: ['ok']),
    type: 'success',
    data: gym_list.GymData(
      area: [],
      gymImagePath: gym_list.GymImagePath(
        baseUrl: 'https://example.com',
        pathLocation: 'gyms',
        defaultImage: 'default.png',
      ),
      gymList: [
        gym_list.GymItem(
          id: 1,
          areaId: 1,
          slug: 'elite-gym',
          name: 'Apex Luxury Wellness & Personal Fitness Club',
          managerName: 'Coach Tariq',
          experience: '8',
          speciality:
              'Personal Training, Pilates Reformer Studio, Recovery Sauna',
          contact: '+97444123456',
          address: 'West Bay Lagoon',
          offDays: 'Friday',
          numberOfDates: 30,
          image: 'gym.jpg',
          status: 1,
          createdAt: DateTime(2026),
          distance: '4.7 km away',
        ),
      ],
    ),
  );

  late final gym_checkout.GymCheckoutModel _fakeCheckout =
      gym_checkout.GymCheckoutModel(
        message: gym_checkout.Message(success: ['ok']),
        type: 'success',
        data: gym_checkout.Data(
          price: '200.00',
          date: '17 December, 2026',
          message: '',
          service: ['Personal Training Session'],
          slug: 'gym-1',
          userId: 1,
          gymId: 1,
          scheduleId: 1,
          totalCharge: '10.00',
          payablePrice: '210.00',
          status: 1,
          serialNumber: 5,
          updatedAt: DateTime(2026),
          createdAt: DateTime(2026),
          id: 1,
        ),
      );

  @override
  void onInit() {
    serviceList.assignAll([
      gym_services.Item(
        id: '1',
        title: 'Personal Training',
        heading: '',
        slug: 'pt',
        image: '',
      ),
      gym_services.Item(
        id: '2',
        title: 'Pilates Reformer',
        heading: '',
        slug: 'pilates',
        image: '',
      ),
    ]);
    isFilteredByService.value = true;
    selectedServiceName = 'Personal Training & Recovery';
    filteredGyms.assignAll(_fakeGymList.data.gymList);
    type.assignAll([ScheduleBookModel(type: '1-on-1 Coaching', price: '200')]);
    availableSlot.assignAll(['09:00 - 10:00']);
  }

  @override
  bool get isLoading => false;
  @override
  bool get isServiceDataLoading => false;
  @override
  bool get isServiceLoading => false;
  @override
  bool get isUpdateLoading => false;
  @override
  bool get isCheckoutLoading => false;
  @override
  gym_list.GymListModel? get gymListModel => _fakeGymList;
  @override
  gym_checkout.GymCheckoutModel? get checkoutModel => _fakeCheckout;

  @override
  Future<gym_list.GymListModel?> getGymListProcess() async => _fakeGymList;
  @override
  Future<GymScheduleServiceModel?> getGymScheduleAndServiceProcess() async =>
      null;
  @override
  Future<gym_services.GymServicesDataModel?> getGymServiceData() async => null;
  @override
  Future<SearchGymModel?> searchGymProcess() async => null;
  @override
  Future<CheckGymScheduleModel?> checkGymScheduleProcess(String date) async =>
      null;
}

class _FakePaddleHomeController extends PaddleHomeScreenController {
  late final paddle_list.PaddleListModel _fakePaddleList =
      paddle_list.PaddleListModel(
        message: paddle_list.Message(success: ['ok']),
        type: 'success',
        data: paddle_list.Data(
          area: [],
          paddleImagePath: paddle_list.PaddleImagePath(
            baseUrl: 'https://example.com',
            pathLocation: 'paddles',
            defaultImage: 'default.png',
          ),
          paddleList: [
            paddle_list.PaddleList(
              id: 1,
              areaId: 1,
              slug: 'padel-arena',
              name: 'Doha Premier Indoor Championship Padel Arena',
              managerName: 'Carlos',
              experience: '6',
              speciality:
                  'Championship Courts, Private Coaching, Equipment Rental',
              contact: '+97444123456',
              address: 'Aspire Zone',
              offDays: 'Friday',
              numberOfDates: 30,
              image: 'paddle.jpg',
              status: 1,
              createdAt: DateTime(2026),
              distance: '6.1 km away',
            ),
          ],
        ),
      );

  late final paddle_checkout.PaddleCheckoutModel _fakeCheckout =
      paddle_checkout.PaddleCheckoutModel(
        message: paddle_checkout.Message(success: ['ok']),
        type: 'success',
        data: paddle_checkout.Data(
          price: '180.00',
          date: '18 December, 2026',
          message: '',
          service: ['Court Booking 90 Min'],
          slug: 'paddle-1',
          userId: 1,
          paddleId: 1,
          scheduleId: 1,
          totalCharge: '10.00',
          payablePrice: '190.00',
          status: 1,
          serialNumber: 9,
          updatedAt: DateTime(2026),
          createdAt: DateTime(2026),
          id: 1,
        ),
      );

  @override
  void onInit() {
    serviceList.assignAll([
      paddle_services.Item(
        id: '1',
        title: 'Indoor Courts',
        heading: '',
        slug: 'indoor',
        image: '',
      ),
      paddle_services.Item(
        id: '2',
        title: 'Padel Coaching',
        heading: '',
        slug: 'coaching',
        image: '',
      ),
    ]);
    isFilteredByService.value = true;
    selectedServiceName = 'Championship Courts & Coaching';
    filteredPaddles.assignAll(_fakePaddleList.data.paddleList);
    type.assignAll([ScheduleBookModel(type: 'Court Rental 90m', price: '180')]);
    availableSlot.assignAll(['18:00 - 19:30']);
  }

  @override
  bool get isLoading => false;
  @override
  bool get isServiceDataLoading => false;
  @override
  bool get isServiceLoading => false;
  @override
  bool get isUpdateLoading => false;
  @override
  bool get isCheckoutLoading => false;
  @override
  paddle_list.PaddleListModel? get paddleListModel => _fakePaddleList;
  @override
  paddle_checkout.PaddleCheckoutModel? get checkoutModel => _fakeCheckout;

  @override
  Future<paddle_list.PaddleListModel?> getPaddleListProcess() async =>
      _fakePaddleList;
  @override
  Future<PaddleScheduleServiceModel?>
  getPaddleScheduleAndServiceProcess() async => null;
  @override
  Future<paddle_services.PaddleServicesDataModel?>
  getPaddleServiceData() async => null;
  @override
  Future<SearchPaddleModel?> searchPaddleProcess() async => null;
  @override
  Future<CheckPaddleScheduleModel?> checkPaddleScheduleProcess(
    String date,
  ) async => null;
}

class _FakeBookingController extends BookingController {
  late final booking_model.BookingModel _fakeSalonBookings =
      booking_model.BookingModel(
        message: booking_model.Message(success: ['ok']),
        type: 'success',
        data: booking_model.BookingData(
          imagePath: booking_model.ImagePath(
            baseUrl: 'https://example.com',
            pathLocation: 'bookings',
            defaultImage: 'default.png',
          ),
          bookings: [
            booking_model.BookingDatum(
              id: 1,
              type: 'parlour',
              slug: 'b1',
              trxId: 'TRX-1',
              parlourName: 'Royal Luxury Bridal Makeup & Hair Salon Doha',
              clinicName: '',
              parlourImage: 'salon.jpg',
              clinicImage: '',
              contact: '+97444123456',
              address: 'Pearl Qatar',
              fromTime: '10:00 AM',
              toTime: '11:30 AM',
              service: [
                'Bridal Makeup & Hair Styling Package',
                'Luxury Manicure',
              ],
              date: '15 December, 2026',
              price: '450.00',
              totalCharge: '20.00',
              payablePrice: '470.00',
              paymentMethod: 'MyFatoorah',
              serialNumber: 1,
              status: 6,
            ),
          ],
        ),
      );

  late final booking_model.BookingModel _fakeClinicBookings =
      booking_model.BookingModel(
        message: booking_model.Message(success: ['ok']),
        type: 'success',
        data: booking_model.BookingData(
          imagePath: booking_model.ImagePath(
            baseUrl: 'https://example.com',
            pathLocation: 'bookings',
            defaultImage: 'default.png',
          ),
          bookings: [
            booking_model.BookingDatum(
              id: 2,
              type: 'clinic',
              slug: 'b2',
              trxId: 'TRX-2',
              parlourName: '',
              clinicName: 'Aesthetic Dermatology & Laser Clinic',
              parlourImage: '',
              clinicImage: 'clinic.jpg',
              contact: '+97444123456',
              address: 'Lusail',
              fromTime: '02:00 PM',
              toTime: '03:00 PM',
              service: ['Full Face Laser Rejuvenation Treatment'],
              date: '16 December, 2026',
              price: '12500.00',
              totalCharge: '50.00',
              payablePrice: '12550.00',
              paymentMethod: 'MyFatoorah',
              serialNumber: 2,
              status: 2,
            ),
          ],
        ),
      );

  @override
  void onInit() {}
  @override
  bool get isLoading => false;
  @override
  bool get isClinicLoading => false;
  @override
  bool get isLifestyleLoading => false;
  @override
  booking_model.BookingModel? get bookingModel => _fakeSalonBookings;
  @override
  booking_model.BookingModel? get clinicBookingModel => _fakeClinicBookings;
  @override
  booking_model.BookingModel? get lifestyleBookingModel => _fakeSalonBookings;

  @override
  Future<booking_model.BookingModel?> getParlourListProcess() async =>
      _fakeSalonBookings;
  @override
  Future<booking_model.BookingModel?> getClinicBookingListProcess() async =>
      _fakeClinicBookings;
  @override
  Future<booking_model.BookingModel?> getGymBookingListProcess() async =>
      _fakeSalonBookings;
  @override
  Future<booking_model.BookingModel?> getPaddleBookingListProcess() async =>
      _fakeSalonBookings;
  @override
  Future<booking_model.BookingModel?> getLifestyleBookingListProcess() async =>
      _fakeSalonBookings;
}

payment_gateways.PaymentGateWaysModel _buildFakeGateways() {
  return payment_gateways.PaymentGateWaysModel(
    message: payment_gateways.Message(success: ['ok']),
    type: 'success',
    data: payment_gateways.Data(
      imagePath: payment_gateways.ImagePath(
        baseUrl: 'https://example.com',
        pathLocation: 'gateways',
        defaultImage: 'default.png',
      ),
      paymentGateway: [
        payment_gateways.PaymentGateway(
          id: 1,
          paymentGatewayId: 1,
          name: 'Credit & Debit Cards QAR',
          alias: 'myfatoorah',
          currencyCode: 'QAR',
          currencySymbol: 'QAR',
          image: 'gw.png',
          minLimit: '1',
          maxLimit: '10000',
          percentCharge: '1',
          fixedCharge: '0',
          rate: '1',
          createdAt: '',
          updatedAt: '',
          gateway: payment_gateways.Gateway(
            id: 1,
            slug: 'myfatoorah',
            code: 1,
            type: 'AUTOMATIC',
            name: 'MyFatoorah Gateway',
            title: 'MyFatoorah Gateway',
            alias: 'myfatoorah',
            image: 'gw.png',
            credentials: null,
            supportedCurrencies: ['QAR'],
            crypto: false,
            desc: null,
            status: 1,
            env: 'SANDBOX',
            lastEditBy: 1,
            createdAt: '',
            updatedAt: '',
          ),
        ),
      ],
    ),
  );
}

class _FakePaymentController extends PaymentController {
  late final payment_gateways.PaymentGateWaysModel _gw = _buildFakeGateways();
  @override
  void onInit() {}
  @override
  bool get isLoading => false;
  @override
  payment_gateways.PaymentGateWaysModel? get paymentGatewaysModel => _gw;
}

class _FakeClinicPaymentController extends ClinicPaymentController {
  late final payment_gateways.PaymentGateWaysModel _gw = _buildFakeGateways();
  @override
  void onInit() {}
  @override
  bool get isLoading => false;
  @override
  payment_gateways.PaymentGateWaysModel? get paymentGatewaysModel => _gw;
}

class _FakeGymPaymentController extends GymPaymentController {
  late final payment_gateways.PaymentGateWaysModel _gw = _buildFakeGateways();
  @override
  void onInit() {}
  @override
  bool get isLoading => false;
  @override
  payment_gateways.PaymentGateWaysModel? get paymentGatewaysModel => _gw;
}

class _FakePaddlePaymentController extends PaddlePaymentController {
  late final payment_gateways.PaymentGateWaysModel _gw = _buildFakeGateways();
  @override
  void onInit() {}
  @override
  bool get isLoading => false;
  @override
  payment_gateways.PaymentGateWaysModel? get paymentGatewaysModel => _gw;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory tempDir;

  setUpAll(() async {
    HttpOverrides.global = _TestHttpOverrides();
    GoogleFonts.config.allowRuntimeFetching = false;
    tempDir = Directory.systemTemp.createTempSync('uniq_test_');
    const channel = MethodChannel('plugins.flutter.io/path_provider');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (MethodCall methodCall) async {
          return tempDir.path;
        });
    await GetStorage.init();
    await LocalStorage.saveBaseCurrency(id: 'QAR');
    await LocalStorage.saveLogoImage(logo: 'https://example.com/logo.png');
  });

  tearDownAll(() {
    if (tempDir.existsSync()) {
      tempDir.deleteSync(recursive: true);
    }
  });

  void registerControllers({int bottomNavIndex = 0}) {
    Get.reset();
    Get.put<LanguageController>(_FakeLanguageController(), permanent: true);
    Get.put<ProfileScreenController>(
      _FakeProfileController(),
      permanent: true,
    );
    Get.put<HomeScreenController>(_FakeHomeScreenController(), permanent: true);
    Get.put<ClinicHomeScreenController>(
      _FakeClinicHomeController(),
      permanent: true,
    );
    Get.put<GymHomeScreenController>(
      _FakeGymHomeController(),
      permanent: true,
    );
    Get.put<PaddleHomeScreenController>(
      _FakePaddleHomeController(),
      permanent: true,
    );
    Get.put<BookingController>(_FakeBookingController(), permanent: true);
    Get.put<PaymentController>(_FakePaymentController(), permanent: true);
    Get.put<ClinicPaymentController>(
      _FakeClinicPaymentController(),
      permanent: true,
    );
    Get.put<GymPaymentController>(_FakeGymPaymentController(), permanent: true);
    Get.put<PaddlePaymentController>(
      _FakePaddlePaymentController(),
      permanent: true,
    );
    final btm = Get.put<BottomNavBarController>(
      BottomNavBarController(),
      permanent: true,
    );
    btm.selectedIndex.value = bottomNavIndex;
  }

  Future<void> pumpAndVerifyNoErrors(
    WidgetTester tester, {
    required Widget child,
    required Size size,
    EdgeInsets padding = EdgeInsets.zero,
    String currentRoute = Routes.bottomNavigationBar,
  }) async {
    final List<FlutterErrorDetails> errors = [];
    final previousOnError = FlutterError.onError;
    FlutterError.onError = (FlutterErrorDetails details) {
      errors.add(details);
    };
    addTearDown(() {
      FlutterError.onError = previousOnError;
    });

    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    tester.view.padding = FakeViewPadding(
      left: padding.left,
      top: padding.top,
      right: padding.right,
      bottom: padding.bottom,
    );
    tester.view.viewPadding = FakeViewPadding(
      left: padding.left,
      top: padding.top,
      right: padding.right,
      bottom: padding.bottom,
    );
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
      tester.view.resetPadding();
      tester.view.resetViewPadding();
    });

    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(414, 896),
        builder: (_, _) => GetMaterialApp(
          theme: Themes.light,
          darkTheme: Themes.dark,
          themeMode: ThemeMode.dark,
          initialRoute: currentRoute,
          getPages: [GetPage(name: currentRoute, page: () => child)],
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    final overflowErrors = errors
        .where((e) => e.exceptionAsString().contains('overflowed'))
        .toList();
    expect(
      overflowErrors,
      isEmpty,
      reason:
          'Found overflow errors on $size (padding=$padding): ${overflowErrors.map((e) => e.exceptionAsString()).join('\n')}',
    );
    expect(
      errors,
      isEmpty,
      reason:
          'Found Flutter errors on $size: ${errors.map((e) => e.exceptionAsString()).join('\n')}',
    );
  }

  final viewports = <({String label, Size size, EdgeInsets padding})>[
    (
      label: 'SE1 320x568',
      size: const Size(320, 568),
      padding: const EdgeInsets.only(top: 20, bottom: 0),
    ),
    (
      label: 'Small Android 360x640',
      size: const Size(360, 640),
      padding: const EdgeInsets.only(top: 24, bottom: 24),
    ),
    (
      label: 'iPhone 375x812',
      size: const Size(375, 812),
      padding: const EdgeInsets.only(top: 44, bottom: 34),
    ),
    (
      label: 'Design 414x896',
      size: const Size(414, 896),
      padding: const EdgeInsets.only(top: 47, bottom: 34),
    ),
  ];

  for (final vp in viewports) {
    testWidgets('Service Items screen (BottomNavBar index 4) - ${vp.label}', (
      tester,
    ) async {
      registerControllers(bottomNavIndex: 4);
      await pumpAndVerifyNoErrors(
        tester,
        child: BottomNavBar(),
        size: vp.size,
        padding: vp.padding,
      );
    });

    testWidgets(
      'Bookings screen (BottomNavBar index 2, all tabs) - ${vp.label}',
      (tester) async {
        registerControllers(bottomNavIndex: 2);
        await pumpAndVerifyNoErrors(
          tester,
          child: BottomNavBar(),
          size: vp.size,
          padding: vp.padding,
        );
        // Switch to Clinic and Lifestyle tabs too
        Get.find<BookingController>().selectedTabIndex.value = 1;
        await tester.pump();
        Get.find<BookingController>().selectedTabIndex.value = 2;
        await tester.pump();
      },
    );

    testWidgets('Salons for Makeup (ParlourListScreen) - ${vp.label}', (
      tester,
    ) async {
      registerControllers(bottomNavIndex: 1);
      await pumpAndVerifyNoErrors(
        tester,
        child: const ParlourListScreen(),
        size: vp.size,
        padding: vp.padding,
        currentRoute: Routes.parlourListScreen,
      );
    });

    testWidgets('Clinic / Gym / Paddle Home & List screens - ${vp.label}', (
      tester,
    ) async {
      registerControllers();
      await pumpAndVerifyNoErrors(
        tester,
        child: ClinicHomeScreenMobile(),
        size: vp.size,
        padding: vp.padding,
        currentRoute: Routes.clinicHomeScreen,
      );
      await pumpAndVerifyNoErrors(
        tester,
        child: const ClinicListScreen(),
        size: vp.size,
        padding: vp.padding,
        currentRoute: Routes.clinicListScreen,
      );
      await pumpAndVerifyNoErrors(
        tester,
        child: GymHomeScreenMobile(),
        size: vp.size,
        padding: vp.padding,
        currentRoute: Routes.gymHomeScreen,
      );
      await pumpAndVerifyNoErrors(
        tester,
        child: const GymListScreen(),
        size: vp.size,
        padding: vp.padding,
        currentRoute: Routes.gymListScreen,
      );
      await pumpAndVerifyNoErrors(
        tester,
        child: PaddleHomeScreenMobile(),
        size: vp.size,
        padding: vp.padding,
        currentRoute: Routes.paddleHomeScreen,
      );
      await pumpAndVerifyNoErrors(
        tester,
        child: const PaddleListScreen(),
        size: vp.size,
        padding: vp.padding,
        currentRoute: Routes.paddleListScreen,
      );
    });

    testWidgets('PreHomeScreen & ProfileScreen & Drawer - ${vp.label}', (
      tester,
    ) async {
      registerControllers(bottomNavIndex: 0);
      await pumpAndVerifyNoErrors(
        tester,
        child: PreHomeScreenMobile(),
        size: vp.size,
        padding: vp.padding,
        currentRoute: Routes.preHomeScreen,
      );
      await pumpAndVerifyNoErrors(
        tester,
        child: ProfileScreenMobile(),
        size: vp.size,
        padding: vp.padding,
      );
      await pumpAndVerifyNoErrors(
        tester,
        child: Scaffold(body: DrawerWidget()),
        size: vp.size,
        padding: vp.padding,
      );
    });

    testWidgets('Schedule Book & Appointment Preview screens - ${vp.label}', (
      tester,
    ) async {
      registerControllers();
      await pumpAndVerifyNoErrors(
        tester,
        child: ScheduleBookScreenMobile(),
        size: vp.size,
        padding: vp.padding,
        currentRoute: Routes.scheduleBookScreen,
      );
      await pumpAndVerifyNoErrors(
        tester,
        child: ClinicScheduleBookScreenMobile(),
        size: vp.size,
        padding: vp.padding,
        currentRoute: Routes.clinicScheduleBookScreen,
      );
      await pumpAndVerifyNoErrors(
        tester,
        child: GymScheduleBookScreenMobile(),
        size: vp.size,
        padding: vp.padding,
        currentRoute: Routes.gymScheduleBookScreen,
      );
      await pumpAndVerifyNoErrors(
        tester,
        child: PaddleScheduleBookScreenMobile(),
        size: vp.size,
        padding: vp.padding,
        currentRoute: Routes.paddleScheduleBookScreen,
      );
      await pumpAndVerifyNoErrors(
        tester,
        child: AppointmentPreviewScreen(),
        size: vp.size,
        padding: vp.padding,
        currentRoute: Routes.appointmentPreviewScreen,
      );
      await pumpAndVerifyNoErrors(
        tester,
        child: ClinicAppointmentPreviewScreen(),
        size: vp.size,
        padding: vp.padding,
        currentRoute: Routes.clinicAppointmentPreviewScreen,
      );
      await pumpAndVerifyNoErrors(
        tester,
        child: GymAppointmentPreviewScreen(),
        size: vp.size,
        padding: vp.padding,
        currentRoute: Routes.gymAppointmentPreviewScreen,
      );
      await pumpAndVerifyNoErrors(
        tester,
        child: PaddleAppointmentPreviewScreen(),
        size: vp.size,
        padding: vp.padding,
        currentRoute: Routes.paddleAppointmentPreviewScreen,
      );
    });

    testWidgets('Auth, Notification, Congratulation & AI Beauty - ${vp.label}', (
      tester,
    ) async {
      registerControllers();
      await pumpAndVerifyNoErrors(
        tester,
        child: const Scaffold(
          body: NotificationCardWidget(
            title: 'Your Salon Appointment Confirmed Successfully',
            title2: 'Royal Luxury Bridal Makeup & Beauty Studio',
            day: '15',
            month: 'DEC',
            schedule: '10:00 AM - 11:30 AM (Confirmed)',
            status: 'Confirmed',
          ),
        ),
        size: vp.size,
        padding: vp.padding,
      );
      await pumpAndVerifyNoErrors(
        tester,
        child: const CongratulationScreen(
          title: 'Booking Confirmed Successfully!',
          subTitle:
              'Your salon appointment has been booked and payment completed successfully.',
          route: Routes.bottomNavigationBar,
        ),
        size: vp.size,
        padding: vp.padding,
      );
      await pumpAndVerifyNoErrors(
        tester,
        child: ResetPasswordScreenMobile(),
        size: vp.size,
        padding: vp.padding,
        currentRoute: Routes.resetPasswordScreen,
      );
      await pumpAndVerifyNoErrors(
        tester,
        child: OtpVerificationScreenMobile(),
        size: vp.size,
        padding: vp.padding,
        currentRoute: Routes.otpVerificationScreen,
      );
      await pumpAndVerifyNoErrors(
        tester,
        child: AIBeautyScreen(),
        size: vp.size,
        padding: vp.padding,
        currentRoute: Routes.aiBeautyToolsScreen,
      );
      await pumpAndVerifyNoErrors(
        tester,
        child: SkincareRoutineScreen(),
        size: vp.size,
        padding: vp.padding,
        currentRoute: Routes.skincareRoutineScreen,
      );
      await pumpAndVerifyNoErrors(
        tester,
        child: SkinAnalyzerScreen(),
        size: vp.size,
        padding: vp.padding,
        currentRoute: Routes.skinAnalyzerScreen,
      );
      await pumpAndVerifyNoErrors(
        tester,
        child: StyleRecommenderScreen(),
        size: vp.size,
        padding: vp.padding,
        currentRoute: Routes.styleRecommenderScreen,
      );
      await pumpAndVerifyNoErrors(
        tester,
        child: IngredientCheckerScreen(),
        size: vp.size,
        padding: vp.padding,
        currentRoute: Routes.ingredientCheckerScreen,
      );
      await pumpAndVerifyNoErrors(
        tester,
        child: PollutionGuardAdvisorScreen(),
        size: vp.size,
        padding: vp.padding,
        currentRoute: Routes.pollutionGuardAdvisorScreen,
      );
    });
  }
}
