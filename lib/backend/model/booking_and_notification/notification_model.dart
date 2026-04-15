// To parse this JSON data, do
//
//     final notificationModel = notificationModelFromJson(jsonString);

import 'dart:convert';

NotificationModel notificationModelFromJson(String str) =>
    NotificationModel.fromJson(json.decode(str));

String notificationModelToJson(NotificationModel data) =>
    json.encode(data.toJson());

class NotificationModel {
  NotificationModelMessage message;
  Data data;
  String type;

  NotificationModel({
    required this.message,
    required this.data,
    required this.type,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) =>
      NotificationModel(
        message: NotificationModelMessage.fromJson(json["message"]),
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
  List<Notification> notification;

  Data({required this.notification});

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    notification: json["notification"] == null
        ? []
        : List<Notification>.from(
            json["notification"].map((x) => Notification.fromJson(x)),
          ),
  );

  Map<String, dynamic> toJson() => {
    "notification": List<dynamic>.from(notification.map((x) => x.toJson())),
  };
}

class Notification {
  int id;
  NotificationMessage message;

  Notification({required this.id, required this.message});

  factory Notification.fromJson(Map<String, dynamic> json) => Notification(
    id: json["id"],
    message: NotificationMessage.fromJson(json["message"]),
  );

  Map<String, dynamic> toJson() => {"id": id, "message": message.toJson()};
}

class NotificationMessage {
  String title;
  String parlour;
  String date;
  String fromTime;
  String toTime;
  int serialNumber;
  String success;

  NotificationMessage({
    required this.title,
    required this.parlour,
    required this.date,
    required this.fromTime,
    required this.toTime,
    required this.serialNumber,
    required this.success,
  });

  factory NotificationMessage.fromJson(Map<String, dynamic> json) =>
      NotificationMessage(
        title: json["title"] ?? '',
        parlour: json["parlour"] ?? '',
        date: json["date"] ?? '',
        fromTime: json["from_time"] ?? '',
        toTime: json["to_time"] ?? '',
        serialNumber: json["serial_number"] ?? 0,
        success: json["success"] ?? '',
      );

  Map<String, dynamic> toJson() => {
    "title": title,
    "parlour": parlour,
    "date": date,
    "from_time": fromTime,
    "to_time": toTime,
    "serial_number": serialNumber,
    "success": success,
  };
}

class NotificationModelMessage {
  List<String> success;

  NotificationModelMessage({required this.success});

  factory NotificationModelMessage.fromJson(Map<String, dynamic> json) =>
      NotificationModelMessage(
        success: json["success"] == null
            ? []
            : List<String>.from(json["success"].map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
    "success": List<dynamic>.from(success.map((x) => x)),
  };
}
