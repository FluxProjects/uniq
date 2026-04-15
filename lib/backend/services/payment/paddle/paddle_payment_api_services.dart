import '../../../model/common/common_success_model.dart';
import '../../../model/payment/authorize_submit_method.dart';
import '../../../model/payment/payment_confirm_model.dart';
import '../../../model/payment/payment_gateways_model.dart';
import '../../../model/payment/paypal_confirm_model.dart';
import '../../../model/payment/paystack_model.dart';
import '../../../utils/api_method.dart';
import '../../../utils/custom_snackbar.dart';
import '../../api_endpoint.dart';

class PaddlePaymentApiServices {
  ///* Get payment method list info process api
  static Future<PaymentGateWaysModel?> getPaddlePaymentMethodApi() async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(
        isBasic: false,
      ).get(ApiEndpoint.paddlePaymentMethodURL, code: 200);
      if (mapResponse != null) {
        PaymentGateWaysModel result = PaymentGateWaysModel.fromJson(
          mapResponse,
        );

        return result;
      }
    } catch (e) {
      log.e('🐞🐞🐞 err from paddle payment method api service ==> $e 🐞🐞🐞');
      CustomSnackBar.error(
        'Something went Wrong! in paddle payment method Model',
      );
      return null;
    }
    return null;
  }

  ///* payment confirm process api
  static Future<PaymentConfirmModel?> paddlePaymentConfirmApi({
    required Map<String, dynamic> body,
  }) async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(isBasic: false).post(
        ApiEndpoint.paddlePaymentConfirmURL,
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
      log.e('err from paddle payment confirm process api service ==> $e');
      CustomSnackBar.error('Something went Wrong!');
      return null;
    }
    return null;
  }

  /// Authorize Submit
  static Future<AuthorizeSubmitModel?> paddleAuthorizeSubmitApi({
    required Map<String, dynamic> body,
  }) async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(
        isBasic: false,
      ).post(ApiEndpoint.paddlePaymentConfirmURL, body, code: 200);
      if (mapResponse != null) {
        AuthorizeSubmitModel result = AuthorizeSubmitModel.fromJson(
          mapResponse,
        );
        CustomSnackBar.success(result.message.success.first.toString());
        return result;
      }
    } catch (e) {
      log.e('err from paddle payment confirm process api service ==> $e');
      CustomSnackBar.error('Something went Wrong!');
      return null;
    }
    return null;
  }

  static Future<CommonSuccessModel?> paddleAuthorizeConfirmApi({
    required Map<String, dynamic> body,
  }) async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(
        isBasic: false,
      ).post(ApiEndpoint.paddleAuthorizeConfirm, body);
      if (mapResponse != null) {
        CommonSuccessModel result = CommonSuccessModel.fromJson(mapResponse);

        return result;
      }
    } catch (e) {
      log.e(
        '🐞🐞🐞 err from PaddleAuthorizeConfirm api service ==> $e 🐞🐞🐞',
      );
      CustomSnackBar.error('Something went Wrong!');
      return null;
    }
    return null;
  }

  ///* payment confirm process api
  static Future<PaystackModel?> paddlePaystackConfirmApi({
    required Map<String, dynamic> body,
  }) async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(
        isBasic: false,
      ).post(ApiEndpoint.paddlePaymentConfirmURL, body, code: 200);
      if (mapResponse != null) {
        PaystackModel result = PaystackModel.fromJson(mapResponse);
        CustomSnackBar.success(result.message.success.first.toString());
        return result;
      }
    } catch (e) {
      log.e('err from paddle payment confirm process api service ==> $e');
      CustomSnackBar.error('Something went Wrong!');
      return null;
    }
    return null;
  }

  ///* paddle myfatoorah payment confirm process api
  static Future<PaymentConfirmModel?> paddleMyFatoorahConfirmApi({
    required Map<String, dynamic> body,
  }) async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(isBasic: false).post(
        ApiEndpoint.paddlePaymentConfirmURL,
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
      log.e('err from paddle myfatoorah confirm api service ==> $e');
      CustomSnackBar.error('Something went Wrong!');
      return null;
    }
    return null;
  }

  ///* payment paypal confirm process api
  static Future<PaymentPaypalConfirmModel?> paddlePaymentPaypalConfirmApi({
    required Map<String, dynamic> body,
  }) async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(
        isBasic: false,
      ).post(ApiEndpoint.paddlePaymentConfirmURL, body, code: 200);
      if (mapResponse != null) {
        PaymentPaypalConfirmModel result = PaymentPaypalConfirmModel.fromJson(
          mapResponse,
        );
        CustomSnackBar.success(result.message.success.first.toString());
        return result;
      }
    } catch (e) {
      log.e('err from paddle payment confirm process api service ==> $e');
      CustomSnackBar.error('Something went Wrong!');
      return null;
    }
    return null;
  }
}

