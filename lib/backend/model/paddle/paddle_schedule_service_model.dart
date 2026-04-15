import 'dart:convert';

PaddleScheduleServiceModel paddleScheduleServiceModelFromJson(String str) =>
    PaddleScheduleServiceModel.fromJson(json.decode(str));

String paddleScheduleServiceModelToJson(PaddleScheduleServiceModel data) =>
    json.encode(data.toJson());

class PaddleScheduleServiceModel {
  Message message;
  Data data;
  String type;

  PaddleScheduleServiceModel({
    required this.message,
    required this.data,
    required this.type,
  });

  factory PaddleScheduleServiceModel.fromJson(Map<String, dynamic> json) =>
      PaddleScheduleServiceModel(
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
  List<PaddleHasService> paddleHasService;
  List<PaddleHasSchedule> paddleHasSchedule;

  Data({required this.paddleHasService, required this.paddleHasSchedule});

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    paddleHasService: List<PaddleHasService>.from(
      json["paddle_has_service"].map((x) => PaddleHasService.fromJson(x)),
    ),
    paddleHasSchedule: List<PaddleHasSchedule>.from(
      json["paddle_has_schedule"].map((x) => PaddleHasSchedule.fromJson(x)),
    ),
  );

  Map<String, dynamic> toJson() => {
    "paddle_has_service": List<dynamic>.from(
      paddleHasService.map((x) => x.toJson()),
    ),
    "paddle_has_schedule": List<dynamic>.from(
      paddleHasSchedule.map((x) => x.toJson()),
    ),
  };
}

class PaddleHasSchedule {
  int id;
  int paddleListId;
  String fromTime;
  String toTime;
  int maxClient;
  int status;

  PaddleHasSchedule({
    required this.id,
    required this.paddleListId,
    required this.fromTime,
    required this.toTime,
    required this.maxClient,
    required this.status,
  });

  factory PaddleHasSchedule.fromJson(Map<String, dynamic> json) =>
      PaddleHasSchedule(
        id: json["id"],
        paddleListId: json["paddle_list_id"],
        fromTime: json["from_time"],
        toTime: json["to_time"],
        maxClient: json["max_client"],
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "paddle_list_id": paddleListId,
    "from_time": fromTime,
    "to_time": toTime,
    "max_client": maxClient,
    "status": status,
  };
}

class PaddleHasService {
  int id;
  int paddleListId;
  String serviceName;
  String price;

  PaddleHasService({
    required this.id,
    required this.paddleListId,
    required this.serviceName,
    required this.price,
  });

  factory PaddleHasService.fromJson(Map<String, dynamic> json) =>
      PaddleHasService(
        id: json["id"],
        paddleListId: json["paddle_list_id"],
        serviceName: json["service_name"],
        price: json["price"],
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "paddle_list_id": paddleListId,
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

