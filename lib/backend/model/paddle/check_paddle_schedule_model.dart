import 'dart:convert';

CheckPaddleScheduleModel checkPaddleScheduleModelFromJson(String str) =>
    CheckPaddleScheduleModel.fromJson(json.decode(str));

String checkPaddleScheduleModelToJson(CheckPaddleScheduleModel data) =>
    json.encode(data.toJson());

class CheckPaddleScheduleModel {
  final Message message;
  final Data data;
  final String type;

  CheckPaddleScheduleModel({
    required this.message,
    required this.data,
    required this.type,
  });

  factory CheckPaddleScheduleModel.fromJson(Map<String, dynamic> json) =>
      CheckPaddleScheduleModel(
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
  final List<Datum> data;

  Data({required this.data});

  factory Data.fromJson(Map<String, dynamic> json) =>
      Data(data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))));

  Map<String, dynamic> toJson() => {
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
  };
}

class Datum {
  final int scheduleId;
  final dynamic total;

  Datum({required this.scheduleId, required this.total});

  factory Datum.fromJson(Map<String, dynamic> json) =>
      Datum(scheduleId: json["schedule_id"], total: json["total"]);

  Map<String, dynamic> toJson() => {"schedule_id": scheduleId, "total": total};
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

