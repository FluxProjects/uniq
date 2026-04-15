import 'dart:convert';

ScheduleAndServiceModel scheduleAndServiceModelFromJson(String str) =>
    ScheduleAndServiceModel.fromJson(json.decode(str));

String scheduleAndServiceModelToJson(ScheduleAndServiceModel data) =>
    json.encode(data.toJson());

class ScheduleAndServiceModel {
  Message message;
  Data data;
  String type;

  ScheduleAndServiceModel({
    required this.message,
    required this.data,
    required this.type,
  });

  factory ScheduleAndServiceModel.fromJson(Map<String, dynamic> json) =>
      ScheduleAndServiceModel(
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
  List<ParlourHasService> parlourHasService;
  List<ParlourHasSchedule> parlourHasSchedule;

  Data({required this.parlourHasService, required this.parlourHasSchedule});

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    parlourHasService: List<ParlourHasService>.from(
      json["parlour_has_service"].map((x) => ParlourHasService.fromJson(x)),
    ),
    parlourHasSchedule: List<ParlourHasSchedule>.from(
      json["parlour_has_schedule"].map((x) => ParlourHasSchedule.fromJson(x)),
    ),
  );

  Map<String, dynamic> toJson() => {
    "parlour_has_service": List<dynamic>.from(
      parlourHasService.map((x) => x.toJson()),
    ),
    "parlour_has_schedule": List<dynamic>.from(
      parlourHasSchedule.map((x) => x.toJson()),
    ),
  };
}

class ParlourHasSchedule {
  int id;
  int parlourListId;
  String fromTime;
  String toTime;
  int maxClient;
  int status;

  ParlourHasSchedule({
    required this.id,
    required this.parlourListId,
    required this.fromTime,
    required this.toTime,
    required this.maxClient,
    required this.status,
  });

  factory ParlourHasSchedule.fromJson(Map<String, dynamic> json) =>
      ParlourHasSchedule(
        id: json["id"],
        parlourListId: json["parlour_list_id"],
        fromTime: json["from_time"],
        toTime: json["to_time"],
        maxClient: json["max_client"],
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "parlour_list_id": parlourListId,
    "from_time": fromTime,
    "to_time": toTime,
    "max_client": maxClient,
    "status": status,
  };
}

class ParlourHasService {
  int id;
  int parlourListId;
  String serviceName;
  String price;

  ParlourHasService({
    required this.id,
    required this.parlourListId,
    required this.serviceName,
    required this.price,
  });

  factory ParlourHasService.fromJson(Map<String, dynamic> json) =>
      ParlourHasService(
        id: json["id"],
        parlourListId: json["parlour_list_id"],
        serviceName: json["service_name"],
        price: json["price"],
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "parlour_list_id": parlourListId,
    "service_name": serviceName,
    "price": price,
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
