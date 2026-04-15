import 'dart:convert';

ClinicBookingModel clinicBookingModelFromJson(String str) =>
    ClinicBookingModel.fromJson(json.decode(str));

String clinicBookingModelToJson(ClinicBookingModel data) =>
    json.encode(data.toJson());

class ClinicBookingModel {
  Message message;
  ClinicBookingData data;
  String type;

  ClinicBookingModel({
    required this.message,
    required this.data,
    required this.type,
  });

  factory ClinicBookingModel.fromJson(Map<String, dynamic> json) =>
      ClinicBookingModel(
        message: Message.fromJson(json["message"]),
        data: ClinicBookingData.fromJson(json["data"]),
        type: json["type"],
      );

  Map<String, dynamic> toJson() => {
    "message": message.toJson(),
    "data": data.toJson(),
    "type": type,
  };
}

class ClinicBookingData {
  List<ClinicDatum> data;
  ClinicImagePath clinicImagePath;

  ClinicBookingData({required this.data, required this.clinicImagePath});

  factory ClinicBookingData.fromJson(Map<String, dynamic> json) =>
      ClinicBookingData(
        data: json["data"] == null
            ? []
            : List<ClinicDatum>.from(
                json["data"].map((x) => ClinicDatum.fromJson(x)),
              ),
        clinicImagePath: ClinicImagePath.fromJson(json["clinic_image_path"]),
      );

  Map<String, dynamic> toJson() => {
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
    "clinic_image_path": clinicImagePath.toJson(),
  };
}

class ClinicDatum {
  int id;
  int clinicId;
  int scheduleId;
  int userId;

  String trxId;
  int bookingExpSeconds;
  String date;
  String paymentMethod;
  String slug;
  String totalCharge;
  String price;
  String payablePrice;

  List<String> service;
  dynamic message;
  String remark;
  int serialNumber;
  int status;
  DateTime createdAt;
  dynamic updatedAt;
  ClinicInfo clinic;
  ClinicSchedule schedule;

  ClinicDatum({
    required this.id,
    required this.clinicId,
    required this.scheduleId,
    required this.userId,
    required this.trxId,
    required this.bookingExpSeconds,
    required this.date,
    required this.paymentMethod,
    required this.slug,
    required this.totalCharge,
    required this.price,
    required this.payablePrice,
    required this.service,
    required this.message,
    required this.remark,
    required this.serialNumber,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.clinic,
    required this.schedule,
  });

  factory ClinicDatum.fromJson(Map<String, dynamic> json) => ClinicDatum(
    id: json["id"],
    clinicId: json["clinic_id"],
    scheduleId: json["schedule_id"],
    userId: json["user_id"],
    trxId: json["trx_id"],
    bookingExpSeconds: json["booking_exp_seconds"],
    date: json["date"],
    paymentMethod: json["payment_method"],
    slug: json["slug"],
    totalCharge: json["total_charge"],
    price: json["price"],
    payablePrice: json["payable_price"],
    service: json["service"] == null
        ? []
        : List<String>.from(json["service"].map((x) => x)),
    message: json["message"],
    remark: json["remark"],
    serialNumber: json["serial_number"],
    status: json["status"],
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"],
    clinic: ClinicInfo.fromJson(json["clinic"]),
    schedule: ClinicSchedule.fromJson(json["schedule"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "clinic_id": clinicId,
    "schedule_id": scheduleId,
    "user_id": userId,
    "trx_id": trxId,
    "booking_exp_seconds": bookingExpSeconds,
    "date": date,
    "payment_method": paymentMethod,
    "slug": slug,
    "total_charge": totalCharge,
    "price": price,
    "payable_price": payablePrice,
    "service": List<dynamic>.from(service.map((x) => x)),
    "message": message,
    "remark": remark,
    "serial_number": serialNumber,
    "status": status,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt,
    "clinic": clinic.toJson(),
    "schedule": schedule.toJson(),
  };
}

class ClinicInfo {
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
  DateTime updatedAt;

  ClinicInfo({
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
    required this.updatedAt,
  });

  factory ClinicInfo.fromJson(Map<String, dynamic> json) => ClinicInfo(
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
    updatedAt: DateTime.parse(json["updated_at"]),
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
    "created_at":
        "${createdAt.year.toString().padLeft(4, '0')}-${createdAt.month.toString().padLeft(2, '0')}-${createdAt.day.toString().padLeft(2, '0')}",
    "updated_at":
        "${updatedAt.year.toString().padLeft(4, '0')}-${updatedAt.month.toString().padLeft(2, '0')}-${updatedAt.day.toString().padLeft(2, '0')}",
  };
}

class ClinicSchedule {
  int id;
  int clinicListId;
  String fromTime;
  String toTime;
  int maxClient;
  int status;
  DateTime createdAt;
  dynamic updatedAt;

  ClinicSchedule({
    required this.id,
    required this.clinicListId,
    required this.fromTime,
    required this.toTime,
    required this.maxClient,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ClinicSchedule.fromJson(Map<String, dynamic> json) => ClinicSchedule(
    id: json["id"],
    clinicListId: json["clinic_list_id"],
    fromTime: json["from_time"],
    toTime: json["to_time"],
    maxClient: json["max_client"],
    status: json["status"],
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "clinic_list_id": clinicListId,
    "from_time": fromTime,
    "to_time": toTime,
    "max_client": maxClient,
    "status": status,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt,
  };
}

class ClinicImagePath {
  String baseUrl;
  String pathLocation;
  String defaultImage;

  ClinicImagePath({
    required this.baseUrl,
    required this.pathLocation,
    required this.defaultImage,
  });

  factory ClinicImagePath.fromJson(Map<String, dynamic> json) =>
      ClinicImagePath(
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
