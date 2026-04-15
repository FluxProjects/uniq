import 'dart:convert';
import '../../model/booking_and_notification/booking_model.dart';
import '../../model/booking_and_notification/notification_model.dart';
import '../../utils/api_method.dart';
import '../../utils/custom_snackbar.dart';
import '../api_endpoint.dart';
import '../../local_storage/local_storage.dart';

class BookingAndNotificationServices {
  ///* Get booking list info process api
  static Future<BookingModel?> getBookingDataApi() async {
    Map<String, dynamic>? mapResponse;
    try {
      // Verify token before making request
      String? token = LocalStorage.getToken();
      log.i('🔑 Auth Token Present: ${token != null}');
      if (token != null) {
        log.i('🔑 Token Length: ${token.length} characters');
        log.i(
          '🔑 Token Preview: ${token.substring(0, token.length > 20 ? 20 : token.length)}...',
        );
      } else {
        log.e('❌ NO AUTH TOKEN FOUND! User might not be logged in.');
      }

      mapResponse = await ApiMethod(
        isBasic: false,
      ).get(ApiEndpoint.bookingListURL, code: 200);

      // Enhanced logging
      log.i('═══════════════════════════════════════════════════');
      log.i('📥 SALON BOOKING API RESPONSE');
      log.i('═══════════════════════════════════════════════════');
      log.i(
        'Full Response: ${JsonEncoder.withIndent('  ').convert(mapResponse ?? {})}',
      );

      if (mapResponse != null) {
        log.i('Response Type: ${mapResponse['type']}');
        log.i('Message: ${mapResponse['message']}');

        if (mapResponse['data'] != null &&
            mapResponse['data']['bookings'] != null) {
          var bookings = mapResponse['data']['bookings'] as List;
          log.i('Total Bookings Count: ${bookings.length}');

          for (int i = 0; i < bookings.length; i++) {
            var booking = bookings[i];
            log.i('--- Booking #${i + 1} ---');
            log.i('  ID: ${booking['id']}');
            log.i('  Type: ${booking['type']}');
            log.i('  Parlour Name: ${booking['parlour_name']}');
            log.i('  Parlour Contact: ${booking['parlour_contact']}');
            log.i('  Parlour Address: ${booking['parlour_address']}');
            log.i('  Date: ${booking['date']}');
            log.i('  Time: ${booking['from_time']} - ${booking['to_time']}');
            log.i('  Services: ${booking['service']}');
            log.i('  Price: ${booking['price']}');
            log.i('  Status: ${booking['status']}');
          }
        } else {
          log.w('⚠️ No bookings array found in response data');
        }

        log.i('═══════════════════════════════════════════════════');

        BookingModel result = BookingModel.fromJson(mapResponse);
        return result;
      }
    } catch (e, stackTrace) {
      log.e('🐞🐞🐞 err from booking list api service ==> $e 🐞🐞🐞');
      log.e('Stack trace: $stackTrace');
      CustomSnackBar.error('Something went Wrong! in booking list Model');
      return null;
    }
    return null;
  }

  ///* Get clinic booking list info process api
  static Future<BookingModel?> getClinicBookingDataApi() async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(
        isBasic: false,
      ).get(ApiEndpoint.clinicBookingListURL, code: 200);

      // Enhanced logging
      log.i('═══════════════════════════════════════════════════');
      log.i('📥 CLINIC BOOKING API RESPONSE');
      log.i('═══════════════════════════════════════════════════');
      log.i(
        'Full Response: ${JsonEncoder.withIndent('  ').convert(mapResponse ?? {})}',
      );

      if (mapResponse != null) {
        log.i('Response Type: ${mapResponse['type']}');
        log.i('Message: ${mapResponse['message']}');

        if (mapResponse['data'] != null &&
            mapResponse['data']['bookings'] != null) {
          var bookings = mapResponse['data']['bookings'] as List;
          log.i('Total Bookings Count: ${bookings.length}');

          for (int i = 0; i < bookings.length; i++) {
            var booking = bookings[i];
            log.i('--- Booking #${i + 1} ---');
            log.i('  ID: ${booking['id']}');
            log.i('  Type: ${booking['type']}');
            log.i('  Clinic Name: ${booking['clinic_name']}');
            log.i('  Clinic Contact: ${booking['clinic_contact']}');
            log.i('  Clinic Address: ${booking['clinic_address']}');
            log.i('  Date: ${booking['date']}');
            log.i('  Time: ${booking['from_time']} - ${booking['to_time']}');
            log.i('  Services: ${booking['service']}');
            log.i('  Price: ${booking['price']}');
            log.i('  Status: ${booking['status']}');
          }
        } else {
          log.w('⚠️ No bookings array found in response data');
        }

        log.i('═══════════════════════════════════════════════════');

        BookingModel result = BookingModel.fromJson(mapResponse);
        return result;
      }
    } catch (e, stackTrace) {
      log.e('🐞🐞🐞 err from clinic booking list api service ==> $e 🐞🐞🐞');
      log.e('Stack trace: $stackTrace');
      CustomSnackBar.error(
        'Something went Wrong! in clinic booking list Model',
      );
      return null;
    }
    return null;
  }

  ///* Get notification list info process api
  static Future<NotificationModel?> getNotificationDataApi() async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(
        isBasic: false,
      ).get(ApiEndpoint.notificationListURL, code: 200, showResult: true);
      if (mapResponse != null) {
        NotificationModel result = NotificationModel.fromJson(mapResponse);
        return result;
      }
    } catch (e) {
      log.e('🐞🐞🐞 err from  notification list api service ==> $e 🐞🐞🐞');
      CustomSnackBar.error('Something went Wrong! in notification list Model');
      return null;
    }
    return null;
  }
}
