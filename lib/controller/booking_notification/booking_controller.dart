import 'package:uniq/backend/services/booking_and_notification/booking_and_notification_services.dart';
import 'package:uniq/utils/basic_screen_imports.dart';

import '../../backend/model/booking_and_notification/booking_model.dart';
import '../../backend/services/api_services.dart';

class BookingController extends GetxController {
  BookingController() {
    log.i('BookingController instance created');
  }

  @override
  void onInit() {
    log.i('🚀🚀🚀 BookingController onInit triggered 🚀🚀🚀');
    super.onInit();
    log.i('Calling getParlourListProcess...');
    getParlourListProcess();
    log.i('Calling getClinicBookingListProcess...');
    getClinicBookingListProcess();
    log.i('Both API calls initiated from onInit');
    log.i('Calling getGymBookingListProcess...');
    getGymBookingListProcess();
    log.i('Calling getPaddleBookingListProcess...');
    getPaddleBookingListProcess();
    getLifestyleBookingListProcess();
  }

  /// >> set loading process & booking list model
  final _isLoading = false.obs;
  BookingModel? _bookingModel;

  /// >> get loading process & booking list model
  bool get isLoading => _isLoading.value;
  BookingModel? get bookingModel => _bookingModel;

  // clinic bookings
  final _isClinicLoading = false.obs;
  BookingModel? _clinicBookingModel;
  bool get isClinicLoading => _isClinicLoading.value;
  BookingModel? get clinicBookingModel => _clinicBookingModel;

  // gym bookings
  final _isGymLoading = false.obs;
  BookingModel? _gymBookingModel;
  bool get isGymLoading => _isGymLoading.value;
  BookingModel? get gymBookingModel => _gymBookingModel;

  // paddle bookings
  final _isPaddleLoading = false.obs;
  BookingModel? _paddleBookingModel;
  bool get isPaddleLoading => _isPaddleLoading.value;
  // lifestyle bookings
  final _isLifestyleLoading = false.obs;
  BookingModel? _lifestyleBookingModel;
  bool get isLifestyleLoading => _isLifestyleLoading.value;
  BookingModel? get lifestyleBookingModel => _lifestyleBookingModel;

  final RxInt selectedTabIndex = 0.obs;

  ///* Get booking info api process
  Future<BookingModel?> getParlourListProcess() async {
    log.i('🔵🔵🔵 getParlourListProcess started 🔵🔵🔵');
    _isLoading.value = true;
    update();

    log.i('About to call BookingAndNotificationServices.getBookingDataApi()');

    await BookingAndNotificationServices.getBookingDataApi()
        .then((value) {
          log.i('getBookingDataApi returned, value is null: ${value == null}');

          if (value != null) {
            log.i('API RESPONSE TYPE: ${value.type}');
            log.i('TOTAL BOOKINGS FROM API: ${value.data.bookings.length}');
            for (var b in value.data.bookings) {
              log.i(
                'Booking ID: ${b.id}, Type: ${b.type}, Parlour: ${b.parlourName}',
              );
            }

            // Filter STRICTLY for parlour type only
            var filteredBookings = value.data.bookings
                .where((b) => b.type.toLowerCase() == 'parlour')
                .toList();

            _bookingModel = BookingModel(
              message: value.message,
              type: value.type,
              data: BookingData(
                bookings: filteredBookings,
                imagePath: value.data.imagePath,
              ),
            );
            log.i(
              'FILTERED SALON BOOKINGS COUNT: ${_bookingModel!.data.bookings.length}',
            );
          } else {
            log.w('⚠️ API returned null value');
          }
          _isLoading.value = false;
          update();
          log.i('getParlourListProcess completed');
        })
        .catchError((onError) {
          log.e('❌ Error in getParlourListProcess: $onError');
          _isLoading.value = false;
          update();
        });
    return _bookingModel;
  }

  ///* Get clinic booking info api process
  Future<BookingModel?> getClinicBookingListProcess() async {
    log.i('🟢🟢🟢 getClinicBookingListProcess started 🟢🟢🟢');
    _isClinicLoading.value = true;
    update();

    log.i(
      'About to call BookingAndNotificationServices.getClinicBookingDataApi()',
    );

    await BookingAndNotificationServices.getClinicBookingDataApi()
        .then((value) {
          log.i(
            'getClinicBookingDataApi returned, value is null: ${value == null}',
          );

          if (value != null) {
            log.i('API RESPONSE TYPE (CLINIC): ${value.type}');
            log.i(
              'TOTAL CLINIC BOOKINGS FROM API: ${value.data.bookings.length}',
            );

            // Filter STRICTLY for clinic type only
            var filteredBookings = value.data.bookings
                .where((b) => b.type.toLowerCase() == 'clinic')
                .toList();

            _clinicBookingModel = BookingModel(
              message: value.message,
              type: value.type,
              data: BookingData(
                bookings: filteredBookings,
                imagePath: value.data.imagePath,
              ),
            );
            log.i(
              'FILTERED CLINIC BOOKINGS COUNT: ${_clinicBookingModel!.data.bookings.length}',
            );
          } else {
            log.w('⚠️ Clinic API returned null value');
          }
          _isClinicLoading.value = false;
          update();
          log.i('getClinicBookingListProcess completed');
        })
        .catchError((onError) {
          log.e('❌ Error in getClinicBookingListProcess: $onError');
          _isClinicLoading.value = false;
          update();
        });
    return _clinicBookingModel;
  }

  ///* Get gym booking info api process
  Future<BookingModel?> getGymBookingListProcess() async {
    log.i('🟠🟠🟠 getGymBookingListProcess started 🟠🟠🟠');
    _isGymLoading.value = true;
    update();

    log.i('About to call BookingAndNotificationServices.getBookingDataApi() for gym');

    await BookingAndNotificationServices.getBookingDataApi()
        .then((value) {
          log.i('getBookingDataApi returned for gym, value is null: ${value == null}');

          if (value != null) {
            log.i('API RESPONSE TYPE (GYM): ${value.type}');
            log.i('TOTAL GYM BOOKINGS FROM API: ${value.data.bookings.length}');

            // Filter STRICTLY for gym type only
            var filteredBookings = value.data.bookings
                .where((b) => b.type.toLowerCase() == 'gym')
                .toList();

            _gymBookingModel = BookingModel(
              message: value.message,
              type: value.type,
              data: BookingData(
                bookings: filteredBookings,
                imagePath: value.data.imagePath,
              ),
            );
            log.i('FILTERED GYM BOOKINGS COUNT: ${_gymBookingModel!.data.bookings.length}');
          } else {
            log.w('⚠️ Gym API returned null value');
          }
          _isGymLoading.value = false;
          update();
          log.i('getGymBookingListProcess completed');
        })
        .catchError((onError) {
          log.e('❌ Error in getGymBookingListProcess: $onError');
          _isGymLoading.value = false;
          update();
        });
    return _gymBookingModel;
  }

  ///* Get paddle booking info api process
  Future<BookingModel?> getPaddleBookingListProcess() async {
    log.i('🟣🟣🟣 getPaddleBookingListProcess started 🟣🟣🟣');
    _isPaddleLoading.value = true;
    update();

    log.i('About to call BookingAndNotificationServices.getBookingDataApi() for paddle');

    await BookingAndNotificationServices.getBookingDataApi()
        .then((value) {
          log.i('getBookingDataApi returned for paddle, value is null: ${value == null}');

          if (value != null) {
            log.i('API RESPONSE TYPE (PADDLE): ${value.type}');
            log.i('TOTAL PADDLE BOOKINGS FROM API: ${value.data.bookings.length}');

            // Filter STRICTLY for paddle type only
            var filteredBookings = value.data.bookings
                .where((b) => b.type.toLowerCase() == 'paddle')
                .toList();

            _paddleBookingModel = BookingModel(
              message: value.message,
              type: value.type,
              data: BookingData(
                bookings: filteredBookings,
                imagePath: value.data.imagePath,
              ),
            );
            log.i('FILTERED PADDLE BOOKINGS COUNT: ${_paddleBookingModel!.data.bookings.length}');
          } else {
            log.w('⚠️ Paddle API returned null value');
          }
          _isPaddleLoading.value = false;
          update();
          log.i('getPaddleBookingListProcess completed');
        })
        .catchError((onError) {
          log.e('❌ Error in getPaddleBookingListProcess: $onError');
          _isPaddleLoading.value = false;
          update();
        });
    return _paddleBookingModel;
  }

  ///* Get combined Lifestyle (Gym + Paddle) booking process
  Future<BookingModel?> getLifestyleBookingListProcess() async {
    log.i('🟤🟤🟤 getLifestyleBookingListProcess started 🟤🟤🟤');
    _isLifestyleLoading.value = true;
    update();

    await BookingAndNotificationServices.getBookingDataApi()
        .then((value) {
          if (value != null) {
            var filteredBookings = value.data.bookings
                .where((b) =>
                    b.type.toLowerCase() == 'gym' ||
                    b.type.toLowerCase() == 'paddle')
                .toList();

            _lifestyleBookingModel = BookingModel(
              message: value.message,
              type: value.type,
              data: BookingData(
                bookings: filteredBookings,
                imagePath: value.data.imagePath,
              ),
            );
          }
          _isLifestyleLoading.value = false;
          update();
        })
        .catchError((onError) {
          log.e('❌ Error in getLifestyleBookingListProcess: $onError');
          _isLifestyleLoading.value = false;
          update();
        });
    return _lifestyleBookingModel;
  }
}
