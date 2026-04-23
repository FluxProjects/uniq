class GymListModel {
  Message message;
  GymData data;
  String type;

  GymListModel({required this.message, required this.data, required this.type});

  factory GymListModel.fromJson(Map<String, dynamic> json) => GymListModel(
    message: Message.fromJson(json["message"]),
    data: GymData.fromJson(json["data"]),
    type: json["type"],
  );
}

class GymData {
  List<GymArea> area;
  List<GymItem> gymList;
  GymImagePath gymImagePath;

  GymData({required this.area, required this.gymList, required this.gymImagePath});

  factory GymData.fromJson(Map<String, dynamic> json) => GymData(
    area: json["area"] == null ? [] : List<GymArea>.from(json["area"].map((x) => GymArea.fromJson(x))),
    gymList: json["gym_list"] == null ? [] : List<GymItem>.from(json["gym_list"].map((x) => GymItem.fromJson(x))),
    gymImagePath: GymImagePath.fromJson(json["gym_image_path"]),
  );
}

class GymArea {
  int id;
  String slug;
  String name;
  int status;

  GymArea({required this.id, required this.slug, required this.name, required this.status});

  factory GymArea.fromJson(Map<String, dynamic> json) => GymArea(
    id: json["id"], slug: json["slug"], name: json["name"], status: json["status"],
  );
}

class GymImagePath {
  String baseUrl;
  String pathLocation;
  String defaultImage;

  GymImagePath({required this.baseUrl, required this.pathLocation, required this.defaultImage});

  factory GymImagePath.fromJson(Map<String, dynamic> json) => GymImagePath(
    baseUrl: json["base_url"], pathLocation: json["path_location"], defaultImage: json["default_image"],
  );
}

class GymItem {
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
  String? distance;
  double? latitude;
  double? longitude;

  GymItem({
    required this.id, required this.areaId, required this.slug, required this.name,
    required this.managerName, required this.experience, required this.speciality,
    required this.contact, required this.address, required this.offDays,
    required this.numberOfDates, required this.image, required this.status,
    required this.createdAt, this.distance, this.latitude, this.longitude,
  });

  factory GymItem.fromJson(Map<String, dynamic> json) => GymItem(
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
}

class Message {
  List<String> success;
  Message({required this.success});
  factory Message.fromJson(Map<String, dynamic> json) => Message(
    success: json["success"] == null ? [] : List<String>.from(json["success"].map((x) => x)),
  );
}
