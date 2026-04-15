class ParlourListModel {
  Message message;
  Data data;
  String type;

  ParlourListModel({
    required this.message,
    required this.data,
    required this.type,
  });

  factory ParlourListModel.fromJson(Map<String, dynamic> json) =>
      ParlourListModel(
        message: Message.fromJson(json["message"]),
        data: Data.fromJson(json["data"]),
        type: json["type"],
      );
}

class Data {
  List<Area> area;
  List<ParlourList> parlourList;
  ParlourImagePath parlourImagePath;

  Data({
    required this.area,
    required this.parlourList,
    required this.parlourImagePath,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    area: json["area"] == null
        ? []
        : List<Area>.from(json["area"].map((x) => Area.fromJson(x))),
    parlourList: json["parlour_list"] == null
        ? []
        : List<ParlourList>.from(
            json["parlour_list"].map((x) => ParlourList.fromJson(x)),
          ),
    parlourImagePath: ParlourImagePath.fromJson(json["parlour_image_path"]),
  );

  Map<String, dynamic> toJson() => {
    "area": List<dynamic>.from(area.map((x) => x.toJson())),
    "parlour_list": List<dynamic>.from(parlourList.map((x) => x.toJson())),
    "parlour_image_path": parlourImagePath.toJson(),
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

class ParlourImagePath {
  String baseUrl;
  String pathLocation;
  String defaultImage;

  ParlourImagePath({
    required this.baseUrl,
    required this.pathLocation,
    required this.defaultImage,
  });

  factory ParlourImagePath.fromJson(Map<String, dynamic> json) =>
      ParlourImagePath(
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

class ParlourList {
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

  ParlourList({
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

  factory ParlourList.fromJson(Map<String, dynamic> json) => ParlourList(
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
    createdAt: DateTime.parse(json["created_at"]),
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
