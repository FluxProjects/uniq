import 'dart:convert';

GymCheckoutModel gymCheckoutModelFromJson(String str) =>
    GymCheckoutModel.fromJson(json.decode(str));

String gymCheckoutModelToJson(GymCheckoutModel data) =>
    json.encode(data.toJson());

class GymCheckoutModel {
  Message message;
  Data data;
  String type;

  GymCheckoutModel({
    required this.message,
    required this.data,
    required this.type,
  });

  factory GymCheckoutModel.fromJson(Map<String, dynamic> json) =>
      GymCheckoutModel(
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
  String price;
  String date;
  dynamic message;
  List<String> service;
  String slug;
  int userId;
  int gymId;
  int scheduleId;
  String totalCharge;
  String payablePrice;
  int status;
  int serialNumber;
  DateTime updatedAt;
  DateTime createdAt;
  int id;

  Data({
    required this.price,
    required this.date,
    required this.message,
    required this.service,
    required this.slug,
    required this.userId,
    required this.gymId,
    required this.scheduleId,
    required this.totalCharge,
    required this.payablePrice,
    required this.status,
    required this.serialNumber,
    required this.updatedAt,
    required this.createdAt,
    required this.id,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    price: json["price"],
    date: json["date"],
    message: json["message"],
    service: List<String>.from(json["service"].map((x) => x)),
    slug: json["slug"],
    userId: json["user_id"],
    gymId: json["gym_id"],
    scheduleId: json["schedule_id"],
    totalCharge: json["total_charge"],
    payablePrice: json["payable_price"],
    status: json["status"],
    serialNumber: json["serial_number"],
    updatedAt: DateTime.parse(json["updated_at"]),
    createdAt: DateTime.parse(json["created_at"]),
    id: json["id"],
  );

  Map<String, dynamic> toJson() => {
    "price": price,
    "date": date,
    "message": message,
    "service": List<dynamic>.from(service.map((x) => x)),
    "slug": slug,
    "user_id": userId,
    "gym_id": gymId,
    "schedule_id": scheduleId,
    "total_charge": totalCharge,
    "payable_price": payablePrice,
    "status": status,
    "serial_number": serialNumber,
    "updated_at": updatedAt.toIso8601String(),
    "created_at": createdAt.toIso8601String(),
    "id": id,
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

