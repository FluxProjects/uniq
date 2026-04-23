// To parse this JSON data, do
//
//     final paymentGateWaysModel = paymentGateWaysModelFromJson(jsonString);

import 'dart:convert';

PaymentGateWaysModel paymentGateWaysModelFromJson(String str) =>
    PaymentGateWaysModel.fromJson(json.decode(str));

String paymentGateWaysModelToJson(PaymentGateWaysModel data) =>
    json.encode(data.toJson());

class PaymentGateWaysModel {
  Message message;
  Data data;
  String type;

  PaymentGateWaysModel({
    required this.message,
    required this.data,
    required this.type,
  });

  factory PaymentGateWaysModel.fromJson(Map<String, dynamic> json) =>
      PaymentGateWaysModel(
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
  List<PaymentGateway> paymentGateway;
  ImagePath imagePath;

  Data({required this.paymentGateway, required this.imagePath});

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    paymentGateway: List<PaymentGateway>.from(
      json["payment_gateway"].map((x) => PaymentGateway.fromJson(x)),
    ),
    imagePath: ImagePath.fromJson(json["image_path"]),
  );

  Map<String, dynamic> toJson() => {
    "payment_gateway": List<dynamic>.from(
      paymentGateway.map((x) => x.toJson()),
    ),
    "image_path": imagePath.toJson(),
  };
}

class ImagePath {
  String baseUrl;
  String pathLocation;
  String defaultImage;

  ImagePath({
    required this.baseUrl,
    required this.pathLocation,
    required this.defaultImage,
  });

  factory ImagePath.fromJson(Map<String, dynamic> json) => ImagePath(
    baseUrl: json["base_url"],
    pathLocation: json["path_location"],
    defaultImage: json["default_image"],
  );

  Map<String, dynamic> toJson() => {
    "base_url": baseUrl,
    "path_location": pathLocation,
    "default_image": defaultImage,
  };
}

class PaymentGateway {
  int id;
  int paymentGatewayId;
  String name;
  String alias;
  String currencyCode;
  String currencySymbol;
  String? image;
  String minLimit;
  String maxLimit;
  String percentCharge;
  String fixedCharge;
  String rate;
  String createdAt;
  String updatedAt;
  Gateway gateway;

  PaymentGateway({
    required this.id,
    required this.paymentGatewayId,
    required this.name,
    required this.alias,
    required this.currencyCode,
    required this.currencySymbol,
    required this.image,
    required this.minLimit,
    required this.maxLimit,
    required this.percentCharge,
    required this.fixedCharge,
    required this.rate,
    required this.createdAt,
    required this.updatedAt,
    required this.gateway,
  });

  factory PaymentGateway.fromJson(Map<String, dynamic> json) => PaymentGateway(
    id: json["id"],
    paymentGatewayId: json["payment_gateway_id"],
    name: json["name"],
    alias: json["alias"],
    currencyCode: json["currency_code"],
    currencySymbol: json["currency_symbol"],
    image: json["image"],
    minLimit: json["min_limit"],
    maxLimit: json["max_limit"],
    percentCharge: json["percent_charge"],
    fixedCharge: json["fixed_charge"],
    rate: json["rate"],
    createdAt: json["created_at"],
    updatedAt: json["updated_at"],
    gateway: Gateway.fromJson(json["gateway"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "payment_gateway_id": paymentGatewayId,
    "name": name,
    "alias": alias,
    "currency_code": currencyCode,
    "currency_symbol": currencySymbol,
    "image": image,
    "min_limit": minLimit,
    "max_limit": maxLimit,
    "percent_charge": percentCharge,
    "fixed_charge": fixedCharge,
    "rate": rate,
    "created_at": createdAt,
    "updated_at": updatedAt,
    "gateway": gateway.toJson(),
  };
}

class Gateway {
  int id;
  String slug;
  int code;
  String type;
  String name;
  String title;
  String alias;
  String image;
  dynamic credentials;
  List<String> supportedCurrencies;
  bool crypto;
  String? desc;
  int status;
  String env;
  int lastEditBy;
  String createdAt;
  String updatedAt;

  Gateway({
    required this.id,
    required this.slug,
    required this.code,
    required this.type,
    required this.name,
    required this.title,
    required this.alias,
    required this.image,
    required this.credentials,
    required this.supportedCurrencies,
    required this.crypto,
    required this.desc,
    required this.status,
    required this.env,
    required this.lastEditBy,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Gateway.fromJson(Map<String, dynamic> json) => Gateway(
    id: json["id"],
    slug: json["slug"],
    code: json["code"],
    type: json["type"],
    name: json["name"],
    title: json["title"],
    alias: json["alias"],
    image: json["image"],
    credentials: json["credentials"],
    supportedCurrencies: List<String>.from(json["supported_currencies"].map((x) => x)),
    crypto: json["crypto"],
    desc: json["desc"],
    status: json["status"],
    env: json["env"],
    lastEditBy: json["last_edit_by"],
    createdAt: json["created_at"],
    updatedAt: json["updated_at"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "slug": slug,
    "code": code,
    "type": type,
    "name": name,
    "title": title,
    "alias": alias,
    "image": image,
    "credentials": credentials,
    "supported_currencies": List<dynamic>.from(supportedCurrencies.map((x) => x)),
    "crypto": crypto,
    "desc": desc,
    "status": status,
    "env": env,
    "last_edit_by": lastEditBy,
    "created_at": createdAt,
    "updated_at": updatedAt,
  };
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
