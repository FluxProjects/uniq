import 'dart:convert';

GymScheduleServiceModel gymScheduleServiceModelFromJson(String str) =>
    GymScheduleServiceModel.fromJson(json.decode(str));

String gymScheduleServiceModelToJson(GymScheduleServiceModel data) =>
    json.encode(data.toJson());

class GymScheduleServiceModel {
  Message message;
  Data data;
  String type;

  GymScheduleServiceModel({
    required this.message,
    required this.data,
    required this.type,
  });

  factory GymScheduleServiceModel.fromJson(Map<String, dynamic> json) =>
      GymScheduleServiceModel(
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
  List<GymHasService> gymHasService;
  List<GymHasSchedule> gymHasSchedule;

  Data({required this.gymHasService, required this.gymHasSchedule});

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    gymHasService: List<GymHasService>.from(
      json["gym_has_service"].map((x) => GymHasService.fromJson(x)),
    ),
    gymHasSchedule: List<GymHasSchedule>.from(
      json["gym_has_schedule"].map((x) => GymHasSchedule.fromJson(x)),
    ),
  );

  Map<String, dynamic> toJson() => {
    "gym_has_service": List<dynamic>.from(
      gymHasService.map((x) => x.toJson()),
    ),
    "gym_has_schedule": List<dynamic>.from(
      gymHasSchedule.map((x) => x.toJson()),
    ),
  };
}

class GymHasSchedule {
  int id;
  int gymListId;
  String fromTime;
  String toTime;
  int maxClient;
  int status;

  GymHasSchedule({
    required this.id,
    required this.gymListId,
    required this.fromTime,
    required this.toTime,
    required this.maxClient,
    required this.status,
  });

  factory GymHasSchedule.fromJson(Map<String, dynamic> json) =>
      GymHasSchedule(
        id: json["id"],
        gymListId: json["gym_list_id"],
        fromTime: json["from_time"],
        toTime: json["to_time"],
        maxClient: json["max_client"],
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "gym_list_id": gymListId,
    "from_time": fromTime,
    "to_time": toTime,
    "max_client": maxClient,
    "status": status,
  };
}

class GymHasService {
  int id;
  int gymListId;
  String serviceName;
  String price;

  GymHasService({
    required this.id,
    required this.gymListId,
    required this.serviceName,
    required this.price,
  });

  factory GymHasService.fromJson(Map<String, dynamic> json) =>
      GymHasService(
        id: json["id"],
        gymListId: json["gym_list_id"],
        serviceName: json["service_name"],
        price: json["price"],
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "gym_list_id": gymListId,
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

