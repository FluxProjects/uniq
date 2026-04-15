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

  final RxBool isParlourBooking = true.obs;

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
}
