import 'dart:convert';

LoginModel loginModelFromJson(String str) =>
    LoginModel.fromJson(json.decode(str));

String loginModelToJson(LoginModel data) => json.encode(data.toJson());

class LoginModel {
  LoginModel({required this.message, required this.data});

  Message message;
  Data data;

  factory LoginModel.fromJson(Map<String, dynamic> json) => LoginModel(
    message: Message.fromJson(json["message"]),
    data: Data.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "message": message.toJson(),
    "data": data.toJson(),
  };
}

class Data {
  Data({required this.token, required this.user});

  String token;
  User user;

  factory Data.fromJson(Map<String, dynamic> json) =>
      Data(token: json["token"], user: User.fromJson(json["user"]));

  Map<String, dynamic> toJson() => {"token": token, "user": user.toJson()};
}

class User {
  User({
    required this.id,
    required this.companyName,
    required this.firstname,
    required this.lastname,
    required this.username,
    required this.email,
    required this.countryCode,
    required this.mobile,
    required this.refBy,
    required this.balance,
    required this.image,
    required this.address,
    required this.status,
    required this.kycStatus,
    required this.kycInfo,
    required this.kycRejectReasons,
    required this.ev,
    required this.sv,
    required this.verCode,
    required this.verCodeSendAt,
    required this.ts,
    required this.tv,
    required this.tsc,
    required this.createdAt,
    required this.updatedAt,
  });

  int id;
  dynamic companyName;
  String firstname;
  String lastname;
  String username;
  String email;
  String countryCode;
  String mobile;
  int refBy;
  dynamic balance;
  dynamic image;
  Address address;
  int status;
  int kycStatus;
  dynamic kycInfo;
  dynamic kycRejectReasons;
  int ev;
  int sv;
  dynamic verCode;
  dynamic verCodeSendAt;
  int ts;
  int tv;
  dynamic tsc;
  DateTime createdAt;
  DateTime updatedAt;

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json["id"],
    companyName: json["company_name"] ?? '',
    firstname: json["firstname"],
    lastname: json["lastname"],
    username: json["username"],
    email: json["email"],
    countryCode: json["country_code"],
    mobile: json["mobile"],
    refBy: json["ref_by"],
    balance: json["balance"],
    image: json["image"] ?? '',
    address: Address.fromJson(json["address"]),
    status: json["status"],
    kycStatus: json["kyc_status"],
    kycInfo: json["kyc_info"] ?? '',
    kycRejectReasons: json["kyc_reject_reasons"] ?? '',
    ev: json["ev"],
    sv: json["sv"],
    verCode: json["ver_code"] ?? '',
    verCodeSendAt: json["ver_code_send_at"] ?? '',
    ts: json["ts"],
    tv: json["tv"],
    tsc: json["tsc"] ?? '',
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "company_name": companyName,
    "firstname": firstname,
    "lastname": lastname,
    "username": username,
    "email": email,
    "country_code": countryCode,
    "mobile": mobile,
    "ref_by": refBy,
    "balance": balance,
    "image": image,
    "address": address.toJson(),
    "status": status,
    "kyc_status": kycStatus,
    "kyc_info": kycInfo,
    "kyc_reject_reasons": kycRejectReasons,
    "ev": ev,
    "sv": sv,
    "ver_code": verCode,
    "ver_code_send_at": verCodeSendAt,
    "ts": ts,
    "tv": tv,
    "tsc": tsc,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
  };
}

class Address {
  Address({
    required this.address,
    required this.state,
    required this.zip,
    required this.country,
    required this.city,
  });

  String address;
  String state;
  String zip;
  String country;
  String city;

  factory Address.fromJson(Map<String, dynamic> json) => Address(
    address: json["address"],
    state: json["state"],
    zip: json["zip"],
    country: json["country"],
    city: json["city"],
  );

  Map<String, dynamic> toJson() => {
    "address": address,
    "state": state,
    "zip": zip,
    "country": country,
    "city": city,
  };
}

class Message {
  Message({required this.success});

  List<String> success;

  factory Message.fromJson(Map<String, dynamic> json) =>
      Message(success: List<String>.from(json["success"].map((x) => x)));

  Map<String, dynamic> toJson() => {
    "success": List<dynamic>.from(success.map((x) => x)),
  };
}
