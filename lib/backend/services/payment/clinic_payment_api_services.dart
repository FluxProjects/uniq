import '../../model/common/common_success_model.dart';
import '../../model/payment/authorize_submit_method.dart';
import '../../model/payment/payment_confirm_model.dart';
import '../../model/payment/payment_gateways_model.dart';
import '../../model/payment/paypal_confirm_model.dart';
import '../../model/payment/paystack_model.dart';
import '../../utils/api_method.dart';
import '../../utils/custom_snackbar.dart';
import '../api_endpoint.dart';

class ClinicPaymentApiServices {
  ///* Get payment method list info process api
  static Future<PaymentGateWaysModel?> getClinicPaymentMethodApi() async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(
        isBasic: false,
      ).get(ApiEndpoint.clinicPaymentMethodURL, code: 200);
      if (mapResponse != null) {
        PaymentGateWaysModel result = PaymentGateWaysModel.fromJson(
          mapResponse,
        );

        return result;
      }
    } catch (e) {
      log.e('🐞🐞🐞 err from clinic payment method api service ==> $e 🐞🐞🐞');
      CustomSnackBar.error(
        'Something went Wrong! in clinic payment method Model',
      );
      return null;
    }
    return null;
  }

  ///* payment confirm process api
  static Future<PaymentConfirmModel?> clinicPaymentConfirmApi({
    required Map<String, dynamic> body,
  }) async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(isBasic: false).post(
        ApiEndpoint.clinicPaymentConfirmURL,
        body,
        code: 200,
        showResult: true,
      );
      if (mapResponse != null) {
        PaymentConfirmModel result = PaymentConfirmModel.fromJson(mapResponse);
        CustomSnackBar.success(result.message.success.first.toString());
        return result;
      }
    } catch (e) {
      log.e('err from clinic payment confirm process api service ==> $e');
      CustomSnackBar.error('Something went Wrong!');
      return null;
    }
    return null;
  }

  /// Authorize Submit
  static Future<AuthorizeSubmitModel?> clinicAuthorizeSubmitApi({
    required Map<String, dynamic> body,
  }) async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(
        isBasic: false,
      ).post(ApiEndpoint.clinicPaymentConfirmURL, body, code: 200);
      if (mapResponse != null) {
        AuthorizeSubmitModel result = AuthorizeSubmitModel.fromJson(
          mapResponse,
        );
        CustomSnackBar.success(result.message.success.first.toString());
        return result;
      }
    } catch (e) {
      log.e('err from clinic payment confirm process api service ==> $e');
      CustomSnackBar.error('Something went Wrong!');
      return null;
    }
    return null;
  }

  static Future<CommonSuccessModel?> clinicAuthorizeConfirmApi({
    required Map<String, dynamic> body,
  }) async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(
        isBasic: false,
      ).post(ApiEndpoint.clinicAuthorizeConfirm, body);
      if (mapResponse != null) {
        CommonSuccessModel result = CommonSuccessModel.fromJson(mapResponse);

        return result;
      }
    } catch (e) {
      log.e(
        ':ladybug::ladybug::ladybug: err from ClinicServiceCheckout api service ==> $e :ladybug::ladybug::ladybug:',
      );
      CustomSnackBar.error('Something went Wrong!');
      return null;
    }
    return null;
  }

  ///* payment confirm process api
  static Future<PaystackModel?> clinicPaystackConfirmApi({
    required Map<String, dynamic> body,
  }) async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(
        isBasic: false,
      ).post(ApiEndpoint.clinicPaymentConfirmURL, body, code: 200);
      if (mapResponse != null) {
        PaystackModel result = PaystackModel.fromJson(mapResponse);
        CustomSnackBar.success(result.message.success.first.toString());
        return result;
      }
    } catch (e) {
      log.e('err from clinic payment confirm process api service ==> $e');
      CustomSnackBar.error('Something went Wrong!');
      return null;
    }
    return null;
  }

  ///* clinic myfatoorah payment confirm process api
  static Future<PaymentConfirmModel?> clinicMyFatoorahConfirmApi({
    required Map<String, dynamic> body,
  }) async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(isBasic: false).post(
        ApiEndpoint.clinicMyFatoorahConfirmURL,
        body,
        code: 200,
        showResult: true,
      );
      if (mapResponse != null) {
        PaymentConfirmModel result = PaymentConfirmModel.fromJson(mapResponse);
        CustomSnackBar.success(result.message.success.first.toString());
        return result;
      }
    } catch (e) {
      log.e('err from clinic myfatoorah confirm api service ==> $e');
      CustomSnackBar.error('Something went Wrong!');
      return null;
    }
    return null;
  }

  ///* payment paypal confirm process api
  static Future<PaymentPaypalConfirmModel?> clinicPaymentPaypalConfirmApi({
    required Map<String, dynamic> body,
  }) async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(
        isBasic: false,
      ).post(ApiEndpoint.clinicPaymentConfirmURL, body, code: 200);
      if (mapResponse != null) {
        PaymentPaypalConfirmModel result = PaymentPaypalConfirmModel.fromJson(
          mapResponse,
        );
        CustomSnackBar.success(result.message.success.first.toString());
        return result;
      }
    } catch (e) {
      log.e('err from clinic payment confirm process api service ==> $e');
      CustomSnackBar.error('Something went Wrong!');
      return null;
    }
    return null;
  }
}
