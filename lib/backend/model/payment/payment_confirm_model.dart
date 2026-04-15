import 'dart:convert';

PaymentConfirmModel paymentConfirmModelFromJson(String str) =>
    PaymentConfirmModel.fromJson(json.decode(str));

String paymentConfirmModelToJson(PaymentConfirmModel data) =>
    json.encode(data.toJson());

class PaymentConfirmModel {
  Message message;
  Data? data;
  String type;

  PaymentConfirmModel({required this.message, this.data, required this.type});

  factory PaymentConfirmModel.fromJson(Map<String, dynamic> json) =>
      PaymentConfirmModel(
        message: Message.fromJson(json["message"]),
        data: json["data"] != null ? Data.fromJson(json["data"]) : null,
        type: json["type"],
      );

  Map<String, dynamic> toJson() => {
    "message": message.toJson(),
    "data": data?.toJson(),
    "type": type,
  };
}

class Data {
  dynamic gatewayType;
  dynamic gatewayCurrencyName;
  dynamic alias;
  dynamic identify;
  PaymentInformations? paymentInformations;
  dynamic url;
  dynamic method;

  Data({
    required this.gatewayType,
    required this.gatewayCurrencyName,
    required this.alias,
    required this.identify,
    this.paymentInformations,
    required this.url,
    required this.method,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    gatewayType: json["gateway_type"],
    gatewayCurrencyName: json["gateway_currency_name"],
    alias: json["alias"],
    identify: json["identify"],
    paymentInformations: json["payment_informations"] != null
        ? PaymentInformations.fromJson(json["payment_informations"])
        : null,
    url: json["url"],
    method: json["method"],
  );

  Map<String, dynamic> toJson() => {
    "gateway_type": gatewayType,
    "gateway_currency_name": gatewayCurrencyName,
    "alias": alias,
    "identify": identify,
    "payment_informations": paymentInformations?.toJson(),
    "url": url,
    "method": method,
  };
}

class PaymentInformations {
  String trx;
  String gatewayCurrencyName;
  String senderCurCode;
  dynamic senderCurRate;
  dynamic price;
  double totalCharge;
  double payableAmount;
  double totalPayableAmount;
  String exchangeRate;
  String defaultCurrency;

  PaymentInformations({
    required this.trx,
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
        trx: json["trx"]?.toString() ?? "",
        gatewayCurrencyName: json["gateway_currency_name"]?.toString() ?? "",
        senderCurCode: json["sender_cur_code"]?.toString() ?? "",
        senderCurRate: json["sender_cur_rate"],
        price: json["price"],
        totalCharge: (json["total_charge"] ?? 0).toDouble(),
        payableAmount: (json["payable_amount"] ?? 0).toDouble(),
        totalPayableAmount: (json["total_payable_amount"] ?? 0).toDouble(),
        exchangeRate: json["exchange_rate"]?.toString() ?? "",
        defaultCurrency: json["default_currency"]?.toString() ?? "",
      );

  Map<String, dynamic> toJson() => {
    "trx": trx,
    "gateway_currency_name": gatewayCurrencyName,
    "sender_cur_code": senderCurCode,
    "sender_cur_rate": senderCurRate,
    "price": price,
    "total_charge": totalCharge,
    "payable_amount": payableAmount,
    "total_payable_amount": totalPayableAmount,
    "exchange_rate": exchangeRate,
    "default_currency": defaultCurrency,
  };
}

class Message {
  List<String> success;

  Message({required this.success});

  factory Message.fromJson(Map<String, dynamic>? json) => Message(
    success: json != null && json["success"] != null
        ? List<String>.from(json["success"].map((x) => x))
        : [],
  );

  Map<String, dynamic> toJson() => {
    "success": List<dynamic>.from(success.map((x) => x)),
  };
}
