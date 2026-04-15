import 'dart:convert';

ClinicScheduleServiceModel clinicScheduleServiceModelFromJson(String str) =>
    ClinicScheduleServiceModel.fromJson(json.decode(str));

String clinicScheduleServiceModelToJson(ClinicScheduleServiceModel data) =>
    json.encode(data.toJson());

class ClinicScheduleServiceModel {
  Message message;
  Data data;
  String type;

  ClinicScheduleServiceModel({
    required this.message,
    required this.data,
    required this.type,
  });

  factory ClinicScheduleServiceModel.fromJson(Map<String, dynamic> json) =>
      ClinicScheduleServiceModel(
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
  List<ClinicHasService> clinicHasService;
  List<ClinicHasSchedule> clinicHasSchedule;

  Data({required this.clinicHasService, required this.clinicHasSchedule});

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    clinicHasService: List<ClinicHasService>.from(
      json["clinic_has_service"].map((x) => ClinicHasService.fromJson(x)),
    ),
    clinicHasSchedule: List<ClinicHasSchedule>.from(
      json["clinic_has_schedule"].map((x) => ClinicHasSchedule.fromJson(x)),
    ),
  );

  Map<String, dynamic> toJson() => {
    "clinic_has_service": List<dynamic>.from(
      clinicHasService.map((x) => x.toJson()),
    ),
    "clinic_has_schedule": List<dynamic>.from(
      clinicHasSchedule.map((x) => x.toJson()),
    ),
  };
}

class ClinicHasSchedule {
  int id;
  int clinicListId;
  String fromTime;
  String toTime;
  int maxClient;
  int status;

  ClinicHasSchedule({
    required this.id,
    required this.clinicListId,
    required this.fromTime,
    required this.toTime,
    required this.maxClient,
    required this.status,
  });

  factory ClinicHasSchedule.fromJson(Map<String, dynamic> json) =>
      ClinicHasSchedule(
        id: json["id"],
        clinicListId: json["clinic_list_id"],
        fromTime: json["from_time"],
        toTime: json["to_time"],
        maxClient: json["max_client"],
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "clinic_list_id": clinicListId,
    "from_time": fromTime,
    "to_time": toTime,
    "max_client": maxClient,
    "status": status,
  };
}

class ClinicHasService {
  int id;
  int clinicListId;
  String serviceName;
  String price;

  ClinicHasService({
    required this.id,
    required this.clinicListId,
    required this.serviceName,
    required this.price,
  });

  factory ClinicHasService.fromJson(Map<String, dynamic> json) =>
      ClinicHasService(
        id: json["id"],
        clinicListId: json["clinic_list_id"],
        serviceName: json["service_name"],
        price: json["price"],
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "clinic_list_id": clinicListId,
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
