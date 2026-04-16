import '../../../../backend/utils/logger.dart';
import '../../../../controller/booking_notification/booking_controller.dart';
import '../../../../backend/model/common/common_success_model.dart';
import '../../../../backend/model/payment/authorize_submit_method.dart';
import '../../../../views/congratulation/congratulation_screen.dart';
import '../../../../views/dashboard/home/schedule_book/authorize_payment_screen.dart';
import '../../../../backend/model/payment/payment_confirm_model.dart';
import '../../../../backend/services/payment/paddle/paddle_payment_api_services.dart';
import '../../../../utils/basic_screen_imports.dart';
import '../../../../backend/model/payment/payment_gateways_model.dart';
import '../../../../backend/model/payment/paypal_confirm_model.dart';
import '../../../../backend/model/payment/paystack_model.dart';
import '../../../../routes/routes.dart';

final log = logger(PaddlePaymentController);

class PaddlePaymentController extends GetxController {
  // authorize
  final cardNumberController = TextEditingController();
  final cardExpiryController = TextEditingController();
  final cardCVCController = TextEditingController();
  var identifier = "".obs;

  @override
  void onInit() {
    super.onInit();
    getPaddlePaymentGatewaysProcess();
  }

  RxString paymentURL = ''.obs;
  RxString paymentName = ''.obs;
  RxInt selectIndex = 0.obs;

  /// >> set loading process & Payment Gateways Model
  final _isLoading = false.obs;
  PaymentGateWaysModel? _paymentGatewaysModel;

  /// >> get loading process & Payment Gateways Model
  bool get isLoading => _isLoading.value;
  PaymentGateWaysModel? get paymentGatewaysModel => _paymentGatewaysModel;

  ///* Get payment gateways info api process
  Future<PaymentGateWaysModel?> getPaddlePaymentGatewaysProcess() async {
    _isLoading.value = true;
    update();
    await PaddlePaymentApiServices.getPaddlePaymentMethodApi()
        .then((value) {
          if (value != null) {
            _paymentGatewaysModel = value;
          }
          _isLoading.value = false;
          update();
        })
        .catchError((onError) {
          log.e(onError);
          _isLoading.value = false;
          update();
        });
    return _paymentGatewaysModel;
  }

  /// >> set loading process & payment confirm model
  final _isPaymentConfirmLoading = false.obs;
  late PaymentConfirmModel _paymentConfirmModel;

  /// >> get loading process & payment confirm model
  bool get isPaymentConfirmLoading => _isPaymentConfirmLoading.value;
  PaymentConfirmModel get paymentConfirmModel => _paymentConfirmModel;

  Future<PaymentConfirmModel> paddlePaymentConfirmProcess(
    String slug,
    int paymentMethod,
  ) async {
    _isPaymentConfirmLoading.value = true;
    update();

    Map<String, dynamic> inputBody = {
      "slug": slug,
      "payment_method": paymentMethod,
    };

    await PaddlePaymentApiServices.paddlePaymentConfirmApi(body: inputBody)
        .then((value) {
          _paymentConfirmModel = value!;
          paymentURL.value = _paymentConfirmModel.data!.url;
          paymentName.value = _paymentConfirmModel.data!.gatewayCurrencyName;
          debugPrint("🌼🌼🌼🌼🌼🌼 ${paymentURL.value}");

          update();
        })
        .catchError((onError) {
          log.e(onError);
        });

    _isPaymentConfirmLoading.value = false;
    update();
    return _paymentConfirmModel;
  }

  /// >> set loading process & payment confirm model

  late PaystackModel _paystackConfirmModel;

  /// >> get loading process & payment confirm model

  PaystackModel get paystackConfirmModel => _paystackConfirmModel;

  Future<PaystackModel> paddlePaystackConfirmProcess(
    String slug,
    int paymentMethod,
  ) async {
    _isPaymentConfirmLoading.value = true;
    update();

    Map<String, dynamic> inputBody = {
      "slug": slug,
      "payment_method": paymentMethod,
    };

    await PaddlePaymentApiServices.paddlePaystackConfirmApi(body: inputBody)
        .then((value) {
          _paystackConfirmModel = value!;
          paymentURL.value = _paystackConfirmModel.data.url.redirectUrl;
          paymentName.value = _paystackConfirmModel.data.gatewayCurrencyName;
          debugPrint("🌼🌼🌼🌼🌼🌼 ${paymentURL.value}");

          update();
        })
        .catchError((onError) {
          log.e(onError);
        });

    _isPaymentConfirmLoading.value = false;
    update();
    return _paystackConfirmModel;
  }

  late PaymentPaypalConfirmModel _addMoneyPaypal;

  /// --------------------------- Api function ----------------------------------
  // change password
  Future<PaymentPaypalConfirmModel> paddleAddMoneyPaypal(
    String slug,
    int paymentMethod,
  ) async {
    _isPaymentConfirmLoading.value = true;
    update();
    Map<String, dynamic> inputBody = {
      "slug": slug,
      "payment_method": paymentMethod,
    };

    await PaddlePaymentApiServices.paddlePaymentPaypalConfirmApi(body: inputBody)
        .then((value) {
          if (value != null) {
            _addMoneyPaypal = value;
            final data = _addMoneyPaypal.data.url;
            for (int i = 0; i < data.length; i++) {
              if (data[i].rel.contains('approve')) {
                paymentURL.value = data[i].href;
              }
            }
            Get.toNamed(Routes.paypalWebPaymentScreen);
          }
          _isPaymentConfirmLoading.value = false;
          update();
        })
        .catchError((onError) {
          log.e(onError);
          _isPaymentConfirmLoading.value = false;
          update();
        });

    return _addMoneyPaypal;
  }

  late AuthorizeSubmitModel _authorizeSubmitModel;

  /// --------------------------- Api function ----------------------------------
  // change password
  Future<AuthorizeSubmitModel> paddleAuthorizeSubmitProcess(
    String slug,
    int paymentMethod,
  ) async {
    _isPaymentConfirmLoading.value = true;
    update();
    Map<String, dynamic> inputBody = {
      "slug": slug,
      "payment_method": paymentMethod,
    };

    await PaddlePaymentApiServices.paddleAuthorizeSubmitApi(body: inputBody)
        .then((value) {
          if (value != null) {
            _authorizeSubmitModel = value;
            identifier.value =
                _authorizeSubmitModel.data.paymentInformations.identifier;
            Get.toNamed(Routes.scheduleBookScreen);
          }
          _isPaymentConfirmLoading.value = false;
          update();
        })
        .catchError((onError) {
          log.e(onError);
          _isPaymentConfirmLoading.value = false;
          update();
        });

    return _authorizeSubmitModel;
  }

  final _isAuthorizeConfirmLoading = false.obs;
  bool get isAuthorizeConfirmLoading => _isAuthorizeConfirmLoading.value;
  late CommonSuccessModel _commonSuccessModel;
  CommonSuccessModel get commonSuccessModel => _commonSuccessModel;

  Future<CommonSuccessModel> paddleAuthorizeConfirmProcess() async {
    _isAuthorizeConfirmLoading.value = true;
    update();
    Map<String, dynamic> inputBody = {
      'identifier': identifier.value,
      'card_number': cardNumberController.text,
      'date': cardExpiryController.text,
      'code': cardCVCController.text,
    };
    await PaddlePaymentApiServices.paddleAuthorizeConfirmApi(body: inputBody)
        .then((value) {
          _commonSuccessModel = value!;
          if (Get.isRegistered<BookingController>()) {
            Get.find<BookingController>().getPaddleBookingListProcess();
          }
          Get.to(
            CongratulationScreen(
              title: Strings.congratulation,
              subTitle: Strings.successPayment,
              route: Routes.bottomNavigationBar,
            ),
          );
          _isAuthorizeConfirmLoading.value = false;
          update();
        })
        .catchError((onError) {
          log.e(onError);
        });
    _isAuthorizeConfirmLoading.value = false;
    update();
    return _commonSuccessModel;
  }

  Future<PaymentConfirmModel> paddleMyFatoorahProcess(
    String slug,
    int paymentMethod,
  ) async {
    _isPaymentConfirmLoading.value = true;
    update();
    Map<String, dynamic> inputBody = {
      "slug": slug,
      "payment_method": paymentMethod,
    };
    await PaddlePaymentApiServices.paddleMyFatoorahConfirmApi(body: inputBody)
        .then((value) {
          _paymentConfirmModel = value!;
          paymentURL.value = _paymentConfirmModel.data!.url;
          paymentName.value = _paymentConfirmModel.data!.gatewayCurrencyName;
          update();
        })
        .catchError((onError) {
          log.e(onError);
        });
    _isPaymentConfirmLoading.value = false;
    update();
    return _paymentConfirmModel;
  }

  Future<void> paddleCashPaymentProcess(String slug) async {
    _isPaymentConfirmLoading.value = true;
    update();

    Map<String, dynamic> inputBody = {
      "slug": slug,
      "payment_method": "Cash Payment",
    };

    await PaddlePaymentApiServices.paddlePaymentConfirmApi(body: inputBody)
        .then((value) {
          if (value != null) {
            if (Get.isRegistered<BookingController>()) {
              Get.find<BookingController>().getPaddleBookingListProcess();
            }
            Get.to(
              CongratulationScreen(
                title: Strings.congratulation.tr,
                subTitle: Strings.successPayment.tr,
                route: Routes.bottomNavigationBar,
              ),
            );
          }
          _isPaymentConfirmLoading.value = false;
          update();
        })
        .catchError((onError) {
          log.e(onError);
          _isPaymentConfirmLoading.value = false;
          update();
        });
  }
}

