import 'package:get/get.dart';
import 'package:uniq/routes/route_pages.dart';

class PaddleListModel {
  Message message;
  Data data;
  String type;

  PaddleListModel({
    required this.message,
    required this.data,
    required this.type,
  });

  factory PaddleListModel.fromJson(Map<String, dynamic> json) =>
      PaddleListModel(
        message: Message.fromJson(json["message"]),
        data: Data.fromJson(json["data"]),
        type: json["type"],
      );
}

class Data {
  List<Area> area;
  List<PaddleList> paddleList;
  PaddleImagePath paddleImagePath;

  Data({
    required this.area,
    required this.paddleList,
    required this.paddleImagePath,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    area: json["area"] == null
        ? []
        : List<Area>.from(json["area"].map((x) => Area.fromJson(x))),
    paddleList: json["paddle_list"] == null
        ? []
        : List<PaddleList>.from(
            json["paddle_list"].map((x) => PaddleList.fromJson(x)),
          ),
    paddleImagePath: PaddleImagePath.fromJson(json["paddle_image_path"]),
  );

  Map<String, dynamic> toJson() => {
    "area": List<dynamic>.from(area.map((x) => x.toJson())),
    "paddle_list": List<dynamic>.from(paddleList.map((x) => x.toJson())),
    "paddle_image_path": paddleImagePath.toJson(),
  };
}

class Area {
  int id;
  String slug;
  String name;
  int status;

  Area({
    required this.id,
    required this.slug,
    required this.name,
    required this.status,
  });

  factory Area.fromJson(Map<String, dynamic> json) => Area(
    id: json["id"],
    slug: json["slug"],
    name: json["name"],
    status: json["status"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "slug": slug,
    "name": name,
    "status": status,
  };
}

class PaddleImagePath {
  String baseUrl;
  String pathLocation;
  String defaultImage;

  PaddleImagePath({
    required this.baseUrl,
    required this.pathLocation,
    required this.defaultImage,
  });

  factory PaddleImagePath.fromJson(Map<String, dynamic> json) =>
      PaddleImagePath(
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

class PaddleList {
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
  DateTime createdAt;

  // Local fields for distance calculation
  String? distance;
  double? latitude;
  double? longitude;

  PaddleList({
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
    required this.createdAt,
    this.distance,
    this.latitude,
    this.longitude,
  });

  factory PaddleList.fromJson(Map<String, dynamic> json) => PaddleList(
    id: json["id"] ?? 0,
    areaId: json["area_id"] ?? 0,
    slug: json["slug"] ?? "",
    name: json["name"] ?? "",
    managerName: json["manager_name"] ?? "",
    experience: json["experience"] ?? "",
    speciality: json["speciality"] ?? "",
    contact: json["contact"] ?? "",
    address: json["address"] ?? "",
    offDays: json["off_days"] ?? "",
    numberOfDates: json["number_of_dates"] ?? 0,
    image: json["image"] ?? "",
    status: json["status"] ?? 0,
    createdAt: json["created_at"] != null ? DateTime.parse(json["created_at"]) : DateTime.now(),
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
    "created_at": createdAt.toIso8601String(),
  };
}

class Message {
  List<String> success;

  Message({required this.success});

  factory Message.fromJson(Map<String, dynamic> json) => Message(
    success: json["success"] == null
        ? []
        : List<String>.from(json["success"].map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "success": List<dynamic>.from(success.map((x) => x)),
  };
}

