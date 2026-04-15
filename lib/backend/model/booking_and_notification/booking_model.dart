// To parse this JSON data, do
//
//     final bookingModel = bookingModelFromJson(jsonString);

import 'dart:convert';

BookingModel bookingModelFromJson(String str) =>
    BookingModel.fromJson(json.decode(str));

String bookingModelToJson(BookingModel data) => json.encode(data.toJson());

class BookingModel {
  Message message;
  BookingData data;
  String type;

  BookingModel({required this.message, required this.data, required this.type});

  factory BookingModel.fromJson(Map<String, dynamic> json) => BookingModel(
    message: Message.fromJson(json["message"]),
    data: BookingData.fromJson(json["data"]),
    type: json["type"],
  );

  Map<String, dynamic> toJson() => {
    "message": message.toJson(),
    "data": data.toJson(),
    "type": type,
  };
}

class BookingData {
  List<BookingDatum> bookings;
  ImagePath imagePath;

  BookingData({required this.bookings, required this.imagePath});

  factory BookingData.fromJson(Map<String, dynamic> json) => BookingData(
    bookings: json["bookings"] == null
        ? []
        : List<BookingDatum>.from(
            json["bookings"].map((x) => BookingDatum.fromJson(x)),
          ),
    imagePath: ImagePath.fromJson(json["image_path"]),
  );

  Map<String, dynamic> toJson() => {
    "bookings": List<dynamic>.from(bookings.map((x) => x.toJson())),
    "image_path": imagePath.toJson(),
  };
}

class BookingDatum {
  int id;
  String type;
  String slug;
  String trxId;
  String parlourName;
  String clinicName;
  String parlourImage;
  String clinicImage;
  String contact;
  String address;
  String fromTime;
  String toTime;
  List<String> service;
  String date;
  String price;
  String totalCharge;
  String payablePrice;
  String paymentMethod;
  int serialNumber;
  int status;

  BookingDatum({
    required this.id,
    required this.type,
    required this.slug,
    required this.trxId,
    required this.parlourName,
    required this.clinicName,
    required this.parlourImage,
    required this.clinicImage,
    required this.contact,
    required this.address,
    required this.fromTime,
    required this.toTime,
    required this.service,
    required this.date,
    required this.price,
    required this.totalCharge,
    required this.payablePrice,
    required this.paymentMethod,
    required this.serialNumber,
    required this.status,
  });

  factory BookingDatum.fromJson(Map<String, dynamic> json) {
    // Determine type from the JSON
    String bookingType = (json["type"] ?? 'N/A').toString().toLowerCase();

    return BookingDatum(
      id: json["id"] ?? 0,
      type: json["type"] ?? 'N/A',
      slug: json["slug"] ?? 'N/A',
      trxId: json["trx_id"] ?? 'N/A',
      // Use prefixed fields based on type
      parlourName: json["parlour_name"] ?? json["clinic_name"] ?? 'N/A',
      clinicName: json["clinic_name"] ?? json["parlour_name"] ?? 'N/A',
      parlourImage: json["parlour_image"] ?? json["clinic_image"] ?? '',
      clinicImage: json["clinic_image"] ?? json["parlour_image"] ?? '',
      // Contact and address are prefixed in the API (parlour_contact, clinic_contact, etc.)
      contact:
          json["parlour_contact"] ??
          json["clinic_contact"] ??
          json["contact"] ??
          'N/A',
      address:
          json["parlour_address"] ??
          json["clinic_address"] ??
          json["address"] ??
          'N/A',
      fromTime: json["from_time"]?.toString() ?? 'N/A',
      toTime: json["to_time"]?.toString() ?? 'N/A',
      service: json["service"] == null
          ? []
          : List<String>.from(json["service"].map((x) => x.toString())),
      date: json["date"]?.toString() ?? 'N/A',
      price: json["price"]?.toString() ?? '0.00',
      totalCharge: json["total_charge"]?.toString() ?? '0.00',
      payablePrice: json["payable_price"]?.toString() ?? '0.00',
      paymentMethod: json["payment_method"]?.toString() ?? 'N/A',
      serialNumber: json["serial_number"] ?? 0,
      status: json["status"] ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "type": type,
    "slug": slug,
    "trx_id": trxId,
    "parlour_name": parlourName,
    "clinic_name": clinicName,
    "parlour_image": parlourImage,
    "clinic_image": clinicImage,
    "contact": contact,
    "address": address,
    "from_time": fromTime,
    "to_time": toTime,
    "service": List<dynamic>.from(service.map((x) => x)),
    "date": date,
    "price": price,
    "total_charge": totalCharge,
    "payable_price": payablePrice,
    "payment_method": paymentMethod,
    "serial_number": serialNumber,
    "status": status,
  };

  // Helper getters to simplify UI usage
  String get name => type == 'parlour' ? parlourName : clinicName;
  String get image => type == 'parlour' ? parlourImage : clinicImage;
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

class Message {
  List<String> success;

  Message({required this.success});

  factory Message.fromJson(Map<String, dynamic> json) => Message(
    success: json["success"] == null
        ? []
        : List<String>.from(json["success"].map((x) => x.toString())),
  );

  Map<String, dynamic> toJson() => {
    "success": List<dynamic>.from(success.map((x) => x)),
  };
}
