import 'dart:convert';

PaystackModel paystackModelFromJson(String str) =>
    PaystackModel.fromJson(json.decode(str));

String paystackModelToJson(PaystackModel data) => json.encode(data.toJson());

class PaystackModel {
  final Message message;
  final Data data;
  final String type;

  PaystackModel({
    required this.message,
    required this.data,
    required this.type,
  });

  factory PaystackModel.fromJson(Map<String, dynamic> json) => PaystackModel(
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
  final String gatewayType;
  final String gatewayCurrencyName;
  final String alias;
  final String identify;
  final PaymentInformations paymentInformations;
  final Url url;
  final String method;

  Data({
    required this.gatewayType,
    required this.gatewayCurrencyName,
    required this.alias,
    required this.identify,
    required this.paymentInformations,
    required this.url,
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
    url: Url.fromJson(json["url"]),
    method: json["method"],
  );

  Map<String, dynamic> toJson() => {
    "gateway_type": gatewayType,
    "gateway_currency_name": gatewayCurrencyName,
    "alias": alias,
    "identify": identify,
    "payment_informations": paymentInformations.toJson(),
    "url": url.toJson(),
    "method": method,
  };
}

class PaymentInformations {
  final String trx;
  final String gatewayCurrencyName;
  final String senderCurCode;
  final double senderCurRate;
  final int price;
  final double totalCharge;
  final double payableAmount;
  final double totalPayableAmount;
  final String exchangeRate;
  final String defaultCurrency;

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
        senderCurRate: json["sender_cur_rate"]?.toDouble(),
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
  final String redirectUrl;
  final String redirectLinks;
  final String gatewayType;
  final String accessCode;
  final String reference;

  Url({
    required this.redirectUrl,
    required this.redirectLinks,
    required this.gatewayType,
    required this.accessCode,
    required this.reference,
  });

  factory Url.fromJson(Map<String, dynamic> json) => Url(
    redirectUrl: json["redirect_url"],
    redirectLinks: json["redirect_links"],
    gatewayType: json["gateway_type"],
    accessCode: json["access_code"],
    reference: json["reference"],
  );

  Map<String, dynamic> toJson() => {
    "redirect_url": redirectUrl,
    "redirect_links": redirectLinks,
    "gateway_type": gatewayType,
    "access_code": accessCode,
    "reference": reference,
  };
}

class Message {
  final List<String> success;

  Message({required this.success});

  factory Message.fromJson(Map<String, dynamic> json) =>
      Message(success: List<String>.from(json["success"].map((x) => x)));

  Map<String, dynamic> toJson() => {
    "success": List<dynamic>.from(success.map((x) => x)),
  };
}
