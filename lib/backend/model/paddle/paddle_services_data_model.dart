import 'dart:convert';

PaddleServicesDataModel paddleServicesDataModelFromJson(String str) =>
    PaddleServicesDataModel.fromJson(json.decode(str));

String paddleServicesDataModelToJson(PaddleServicesDataModel data) =>
    json.encode(data.toJson());

class PaddleServicesDataModel {
  Message message;
  Data data;
  String type;

  PaddleServicesDataModel({
    required this.message,
    required this.data,
    required this.type,
  });

  factory PaddleServicesDataModel.fromJson(Map<String, dynamic> json) =>
      PaddleServicesDataModel(
        message: json["message"] is Map<String, dynamic>
            ? Message.fromJson(json["message"])
            : Message(success: []),
        data: json["data"] is Map<String, dynamic>
            ? Data.fromJson(json["data"])
            : Data(
                key: '',
                title: '',
                heading: '',
                imagePath: ImagePath(
                  baseUrl: '',
                  pathLocation: '',
                  defaultImage: '',
                ),
                items: [],
              ),
        type: json["type"] ?? '',
      );

  Map<String, dynamic> toJson() => {
    "message": message.toJson(),
    "data": data.toJson(),
    "type": type,
  };
}

class Data {
  String key;
  String title;
  String heading;
  ImagePath imagePath;
  List<Item> items;

  Data({
    required this.key,
    required this.title,
    required this.heading,
    required this.imagePath,
    required this.items,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    key: json["key"] ?? '',
    title: json["title"] ?? '',
    heading: json["heading"] ?? '',
    imagePath: ImagePath.fromJson(json["image_path"]),
    items: (json["items"] ?? json["categories"]) == null
        ? []
        : List<Item>.from(
            (json["items"] ?? json["categories"]).map((x) => Item.fromJson(x)),
          ),
  );

  Map<String, dynamic> toJson() => {
    "key": key,
    "title": title,
    "heading": heading,
    "image_path": imagePath.toJson(),
    "items": List<dynamic>.from(items.map((x) => x.toJson())),
  };
}

class ImagePath {
  String baseUrl;
  String pathLocation;
  String defaultImage;

  ImagePath({
    required this.baseUrl,
    required this.pathLocation,
    required this.defaultImage,
  });

  factory ImagePath.fromJson(dynamic json) {
    if (json is String) {
      return ImagePath(baseUrl: '', pathLocation: json, defaultImage: '');
    }
    if (json is Map<String, dynamic>) {
      return ImagePath(
        baseUrl: json["base_url"] ?? '',
        pathLocation: json["path_location"] ?? '',
        defaultImage: json["default_image"] ?? '',
      );
    }
    return ImagePath(baseUrl: '', pathLocation: '', defaultImage: '');
  }

  Map<String, dynamic> toJson() => {
    "base_url": baseUrl,
    "path_location": pathLocation,
    "default_image": defaultImage,
  };
}

class Item {
  dynamic image;
  String id;
  String title;
  String heading;
  String slug;

  Item({
    required this.image,
    required this.id,
    required this.title,
    required this.heading,
    required this.slug,
  });

  factory Item.fromJson(Map<String, dynamic> json) => Item(
    image: json["image"] ?? '',
    id: (json["id"] ?? '').toString(),
    title: (json["title"] ?? json["name"] ?? '').toString(),
    heading: json["heading"] ?? '',
    slug: (json["slug"] ?? json["id"] ?? '').toString(),
  );

  Map<String, dynamic> toJson() => {
    "image": image,
    "id": id,
    "title": title,
    "heading": heading,
    "slug": slug,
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

