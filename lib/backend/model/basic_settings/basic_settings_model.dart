// To parse this JSON data, do
//
//     final basicSettingsInfoModel = basicSettingsInfoModelFromJson(jsonString);

import 'dart:convert';

BasicSettingsInfoModel basicSettingsInfoModelFromJson(String str) =>
    BasicSettingsInfoModel.fromJson(json.decode(str));

String basicSettingsInfoModelToJson(BasicSettingsInfoModel data) =>
    json.encode(data.toJson());

class BasicSettingsInfoModel {
  Message message;
  Data data;
  String? type;

  BasicSettingsInfoModel({
    required this.message,
    required this.data,
    this.type,
  });

  factory BasicSettingsInfoModel.fromJson(Map<String, dynamic> json) =>
      BasicSettingsInfoModel(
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
  List<DefaultCurrency> defaultCurrency;
  List<BasicSetting> basicSettings;
  List<SplashScreen> splashScreen;
  List<OnboardScreen> onboardScreen;
  ImagePath basicImagePath;
  ImagePath appImagePath;

  Data({
    required this.defaultCurrency,
    required this.basicSettings,
    required this.splashScreen,
    required this.onboardScreen,
    required this.basicImagePath,
    required this.appImagePath,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    defaultCurrency: List<DefaultCurrency>.from(
      json["default_currency"].map((x) => DefaultCurrency.fromJson(x)),
    ),
    basicSettings: List<BasicSetting>.from(
      json["basic_settings"].map((x) => BasicSetting.fromJson(x)),
    ),
    splashScreen: List<SplashScreen>.from(
      json["splash_screen"].map((x) => SplashScreen.fromJson(x)),
    ),
    onboardScreen: List<OnboardScreen>.from(
      json["onboard_screen"].map((x) => OnboardScreen.fromJson(x)),
    ),
    basicImagePath: ImagePath.fromJson(json["basic_image_path"]),
    appImagePath: ImagePath.fromJson(json["app_image_path"]),
  );

  Map<String, dynamic> toJson() => {
    "default_currency": List<dynamic>.from(
      defaultCurrency.map((x) => x.toJson()),
    ),
    "basic_settings": List<dynamic>.from(basicSettings.map((x) => x.toJson())),
    "splash_screen": List<dynamic>.from(splashScreen.map((x) => x.toJson())),
    "onboard_screen": List<dynamic>.from(onboardScreen.map((x) => x.toJson())),
    "basic_image_path": basicImagePath.toJson(),
    "app_image_path": appImagePath.toJson(),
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

  factory ImagePath.fromJson(Map<String, dynamic> json) => ImagePath(
    baseUrl: json["base_url"] ?? '',
    pathLocation: json["path_location"] ?? '',
    defaultImage: json["default_image"] ?? '',
  );

  Map<String, dynamic> toJson() => {
    "base_url": baseUrl,
    "path_location": pathLocation,
    "default_image": defaultImage,
  };
}

class BasicSetting {
  int id;
  String siteName;
  String baseColor;
  String secondaryColor;
  String siteLogoDark;
  String siteLogo;
  String siteFavDark;
  String siteFav;
  DateTime createdAt;

  BasicSetting({
    required this.id,
    required this.siteName,
    required this.baseColor,
    required this.secondaryColor,
    required this.siteLogoDark,
    required this.siteLogo,
    required this.siteFavDark,
    required this.siteFav,
    required this.createdAt,
  });

  factory BasicSetting.fromJson(Map<String, dynamic> json) => BasicSetting(
    id: json["id"] ?? 0,
    siteName: json["site_name"] ?? '',
    baseColor: json["base_color"] ?? '',
    secondaryColor: json["secondary_color"] ?? '',
    siteLogoDark: json["site_logo_dark"] ?? '',
    siteLogo: json["site_logo"] ?? '',
    siteFavDark: json["site_fav_dark"] ?? '',
    siteFav: json["site_fav"] ?? '',
    createdAt: DateTime.parse(
      json["created_at"] ?? DateTime.now().toIso8601String(),
    ),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "site_name": siteName,
    "base_color": baseColor,
    "secondary_color": secondaryColor,
    "site_logo_dark": siteLogoDark,
    "site_logo": siteLogo,
    "site_fav_dark": siteFavDark,
    "site_fav": siteFav,
    "created_at": createdAt.toIso8601String(),
  };
}

class DefaultCurrency {
  int id;
  String country;
  String name;
  String code;
  String symbol;

  DefaultCurrency({
    required this.id,
    required this.country,
    required this.name,
    required this.code,
    required this.symbol,
  });

  factory DefaultCurrency.fromJson(Map<String, dynamic> json) =>
      DefaultCurrency(
        id: json["id"] ?? 0,
        country: json["country"] ?? '',
        name: json["name"] ?? '',
        code: json["code"] ?? '',
        symbol: json["symbol"] ?? '',
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "country": country,
    "name": name,
    "code": code,
    "symbol": symbol,
  };
}

class OnboardScreen {
  int id;
  String title;
  String subTitle;
  String image;
  // int status;
  // int lastEditBy;
  DateTime createdAt;

  OnboardScreen({
    required this.id,
    required this.title,
    required this.subTitle,
    required this.image,
    // required this.status,
    // required this.lastEditBy,
    required this.createdAt,
  });

  factory OnboardScreen.fromJson(Map<String, dynamic> json) => OnboardScreen(
    id: json["id"] ?? 0,
    title: json["title"] ?? '',
    subTitle: json["sub_title"] ?? '',
    image: json["image"] ?? '',
    // status: json["status"],
    // lastEditBy: json["last_edit_by"],
    createdAt: DateTime.parse(
      json["created_at"] ?? DateTime.now().toIso8601String(),
    ),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "sub_title": subTitle,
    "image": image,
    // "status": status,
    // "last_edit_by": lastEditBy,
    "created_at": createdAt.toIso8601String(),
  };
}

class SplashScreen {
  int id;
  String version;
  dynamic splashScreenImage;
  // DateTime createdAt;

  SplashScreen({
    required this.id,
    required this.version,
    required this.splashScreenImage,
    // required this.createdAt,
  });

  factory SplashScreen.fromJson(Map<String, dynamic> json) => SplashScreen(
    id: json["id"] ?? 0,
    version: json["version"] ?? '',
    splashScreenImage: json["splash_screen_image"] ?? '',
    // createdAt: DateTime.parse(json["created_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "version": version,
    "splash_screen_image": splashScreenImage,
    // "created_at": createdAt.toIso8601String(),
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
