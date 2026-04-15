import 'dart:convert';

SearchParlourModel searchParlourModelFromJson(String str) =>
    SearchParlourModel.fromJson(json.decode(str));

String searchParlourModelToJson(SearchParlourModel data) =>
    json.encode(data.toJson());

class SearchParlourModel {
  Message message;
  List<Datum> data;
  String type;

  SearchParlourModel({
    required this.message,
    required this.data,
    required this.type,
  });

  factory SearchParlourModel.fromJson(Map<String, dynamic> json) =>
      SearchParlourModel(
        message: Message.fromJson(json["message"]),
        data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
        type: json["type"],
      );

  Map<String, dynamic> toJson() => {
    "message": message.toJson(),
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
    "type": type,
  };
}

class Datum {
  int id;
  int areaId;
  String slug;
  String name;
  String managerName;
  String experience;
  String speciality;
  String contact;
  String address;
  String offDays;
  int numberOfDates;
  String image;
  int status;

  Datum({
    required this.id,
    required this.areaId,
    required this.slug,
    required this.name,
    required this.managerName,
    required this.experience,
    required this.speciality,
    required this.contact,
    required this.address,
    required this.offDays,
    required this.numberOfDates,
    required this.image,
    required this.status,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: json["id"],
    areaId: json["area_id"],
    slug: json["slug"],
    name: json["name"],
    managerName: json["manager_name"],
    experience: json["experience"],
    speciality: json["speciality"],
    contact: json["contact"],
    address: json["address"],
    offDays: json["off_days"],
    numberOfDates: json["number_of_dates"],
    image: json["image"],
    status: json["status"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "area_id": areaId,
    "slug": slug,
    "name": name,
    "manager_name": managerName,
    "experience": experience,
    "speciality": speciality,
    "contact": contact,
    "address": address,
    "off_days": offDays,
    "number_of_dates": numberOfDates,
    "image": image,
    "status": status,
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
