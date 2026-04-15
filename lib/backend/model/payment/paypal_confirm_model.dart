// To parse this JSON data, do
//
//     final paymentPaypalConfirmModel = paymentPaypalConfirmModelFromJson(jsonString);

import 'dart:convert';

PaymentPaypalConfirmModel paymentPaypalConfirmModelFromJson(String str) =>
    PaymentPaypalConfirmModel.fromJson(json.decode(str));

String paymentPaypalConfirmModelToJson(PaymentPaypalConfirmModel data) =>
    json.encode(data.toJson());

class PaymentPaypalConfirmModel {
  Message message;
  Data data;
  String type;

  PaymentPaypalConfirmModel({
    required this.message,
    required this.data,
    required this.type,
  });

  factory PaymentPaypalConfirmModel.fromJson(Map<String, dynamic> json) =>
      PaymentPaypalConfirmModel(
        message: Message.fromJson(json["message"]),
        data: Data.fromJson(json["data"]),
        type: json["type"],
      );

  Map<String, dynamic> toJson() => {
    "message": message.toJson(),
    "data": data.toJson(),
    "type": type,
  };
}

class Data {
  String gategayType;
  String gatewayCurrencyName;
  String alias;
  String identify;
  PaymentInformations paymentInformations;
  List<Url> url;
  String method;

  Data({
    required this.gategayType,
    required this.gatewayCurrencyName,
    required this.alias,
    required this.identify,
    required this.paymentInformations,
    required this.url,
    required this.method,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    gategayType: json["gategay_type"],
    gatewayCurrencyName: json["gateway_currency_name"],
    alias: json["alias"],
    identify: json["identify"],
    paymentInformations: PaymentInformations.fromJson(
      json["payment_informations"],
    ),
    url: List<Url>.from(json["url"].map((x) => Url.fromJson(x))),
    method: json["method"],
  );

  Map<String, dynamic> toJson() => {
    "gategay_type": gategayType,
    "gateway_currency_name": gatewayCurrencyName,
    "alias": alias,
    "identify": identify,
    "payment_informations": paymentInformations.toJson(),
    "url": List<dynamic>.from(url.map((x) => x.toJson())),
    "method": method,
  };
}

class PaymentInformations {
  String trx;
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
        trx: json["trx"],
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

class Url {
  String href;
  String rel;
  String method;

  Url({required this.href, required this.rel, required this.method});

  factory Url.fromJson(Map<String, dynamic> json) =>
      Url(href: json["href"], rel: json["rel"], method: json["method"]);

  Map<String, dynamic> toJson() => {"href": href, "rel": rel, "method": method};
}

class Message {
  List<String> success;

  Message({required this.success});

  factory Message.fromJson(Map<String, dynamic> json) =>
      Message(success: List<String>.from(json["success"].map((x) => x)));

  Map<String, dynamic> toJson() => {
    "success": List<dynamic>.from(success.map((x) => x)),
  };
}
