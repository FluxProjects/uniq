class AuthorizeSubmitModel {
  Message message;
  Data data;
  String type;

  AuthorizeSubmitModel({
    required this.message,
    required this.data,
    required this.type,
  });

  factory AuthorizeSubmitModel.fromJson(Map<String, dynamic> json) =>
      AuthorizeSubmitModel(
        message: Message.fromJson(json["message"]),
        data: Data.fromJson(json["data"]),
        type: json["type"],
      );
}

class Data {
  String gatewayType;
  String gatewayCurrencyName;
  String alias;
  String identify;
  PaymentInformations paymentInformations;
  String method;

  Data({
    required this.gatewayType,
    required this.gatewayCurrencyName,
    required this.alias,
    required this.identify,
    required this.paymentInformations,
    required this.method,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    gatewayType: json["gateway_type"],
    gatewayCurrencyName: json["gateway_currency_name"],
    alias: json["alias"],
    identify: json["identify"],
    paymentInformations: PaymentInformations.fromJson(
      json["payment_informations"],
    ),
    method: json["method"],
  );
}

class PaymentInformations {
  String identifier;
  String gatewayCurrencyName;
  String senderCurCode;
  int senderCurRate;
  int price;
  double totalCharge;
  double payableAmount;
  double totalPayableAmount;
  String exchangeRate;
  String defaultCurrency;

  PaymentInformations({
    required this.identifier,
    required this.gatewayCurrencyName,
    required this.senderCurCode,
    required this.senderCurRate,
    required this.price,
    required this.totalCharge,
    required this.payableAmount,
    required this.totalPayableAmount,
    required this.exchangeRate,
    required this.defaultCurrency,
  });

  factory PaymentInformations.fromJson(Map<String, dynamic> json) =>
      PaymentInformations(
        identifier: json["identifier"],
        gatewayCurrencyName: json["gateway_currency_name"],
        senderCurCode: json["sender_cur_code"],
        senderCurRate: json["sender_cur_rate"],
        price: json["price"],
        totalCharge: json["total_charge"]?.toDouble(),
        payableAmount: json["payable_amount"]?.toDouble(),
        totalPayableAmount: json["total_payable_amount"]?.toDouble(),
        exchangeRate: json["exchange_rate"],
        defaultCurrency: json["default_currency"],
      );
}

class Message {
  List<String> success;

  Message({required this.success});

  factory Message.fromJson(Map<String, dynamic> json) =>
      Message(success: List<String>.from(json["success"].map((x) => x)));
}
