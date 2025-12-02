// To parse this JSON data, do
//
//     final authModel = authModelFromJson(jsonString);

import 'dart:convert';

import 'package:hive/hive.dart';
part 'auth_model.g.dart';

AuthModel authModelFromJson(String str) => AuthModel.fromJson(json.decode(str));

String authModelToJson(AuthModel data) => json.encode(data.toJson());

class AuthModel {
  Message? message;
  String? homePage;
  String? fullName;

  AuthModel({this.message, this.homePage, this.fullName});

  AuthModel copyWith({Message? message, String? homePage, String? fullName}) =>
      AuthModel(
        message: message ?? this.message,
        homePage: homePage ?? this.homePage,
        fullName: fullName ?? this.fullName,
      );

  factory AuthModel.fromJson(Map<String, dynamic> json) => AuthModel(
    message: json["message"] == null ? null : Message.fromJson(json["message"]),
    homePage: json["home_page"],
    fullName: json["full_name"],
  );

  Map<String, dynamic> toJson() => {
    "message": message?.toJson(),
    "home_page": homePage,
    "full_name": fullName,
  };
}

@HiveType(typeId: 0)
class Message {
  bool? success;
  String? message;
  List<String>? fiscalYears;
  List<Permission>? permissions;
  List<String>? reports;
  List<dynamic>? approve;
  String? token;
  String? salesPerson;
  String? territory;
  String? priceList;
  String? mrpPriceList;
  String? wholeSalePriceList;
  String? retailPriceList;
  @HiveField(0)
  String? name; 
  @HiveField(1)
  String? designation;
  @HiveField(2)
  dynamic reportsTo;
  @HiveField(3)
  String? department;
  @HiveField(4)
  DateTime? dateOfBirth;
  @HiveField(5)
  DateTime? dateOfJoining;
  dynamic image;
  dynamic personalEmail;
  String? mobile;
  dynamic defaultShift;

  Message({
    this.success,
    this.message,
    this.fiscalYears,
    this.permissions,
    this.reports,
    this.approve,
    this.token,
    this.salesPerson,
    this.territory,
    this.priceList,
    this.mrpPriceList,
    this.wholeSalePriceList,
    this.retailPriceList,
    this.name,
    this.designation,
    this.reportsTo,
    this.department,
    this.dateOfBirth,
    this.dateOfJoining,
    this.image,
    this.personalEmail,
    this.mobile,
    this.defaultShift,
  });

  Message copyWith({
    bool? success,
    String? message,
    List<String>? fiscalYears,
    List<Permission>? permissions,
    List<String>? reports,
    List<dynamic>? approve,
    String? token,
    String? salesPerson,
    String? territory,
    String? priceList,
    String? mrpPriceList,
    String? wholeSalePriceList,
    String? retailPriceList,
    String? name,
    String? designation,
    dynamic reportsTo,
    String? department,
    DateTime? dateOfBirth,
    DateTime? dateOfJoining,
    dynamic image,
    dynamic personalEmail,
    String? mobile,
    dynamic defaultShift,
  }) => Message(
    success: success ?? this.success,
    message: message ?? this.message,
    fiscalYears: fiscalYears ?? this.fiscalYears,
    permissions: permissions ?? this.permissions,
    reports: reports ?? this.reports,
    approve: approve ?? this.approve,
    token: token ?? this.token,
    salesPerson: salesPerson ?? this.salesPerson,
    territory: territory ?? this.territory,
    priceList: priceList ?? this.priceList,
    mrpPriceList: mrpPriceList ?? this.mrpPriceList,
    wholeSalePriceList: wholeSalePriceList ?? this.wholeSalePriceList,
    retailPriceList: retailPriceList ?? this.retailPriceList,
    name: name ?? this.name,
    designation: designation ?? this.designation,
    reportsTo: reportsTo ?? this.reportsTo,
    department: department ?? this.department,
    dateOfBirth: dateOfBirth ?? this.dateOfBirth,
    dateOfJoining: dateOfJoining ?? this.dateOfJoining,
    image: image ?? this.image,
    personalEmail: personalEmail ?? this.personalEmail,
    mobile: mobile ?? this.mobile,
    defaultShift: defaultShift ?? this.defaultShift,
  );

  factory Message.fromJson(Map<String, dynamic> json) => Message(
    success: json["success"],
    message: json["message"],
    fiscalYears: json["fiscal_years"] == null
        ? []
        : List<String>.from(json["fiscal_years"]!.map((x) => x)),
    permissions: json["permissions"] == null
        ? []
        : List<Permission>.from(
            json["permissions"]!.map((x) => Permission.fromJson(x)),
          ),
    reports: json["reports"] == null
        ? []
        : List<String>.from(json["reports"]!.map((x) => x)),
    approve: json["approve"] == null
        ? []
        : List<dynamic>.from(json["approve"]!.map((x) => x)),
    token: json["token"],
    salesPerson: json["sales_person"],
    territory: json["territory"],
    priceList: json["price_list"],
    mrpPriceList: json["mrp_price_list"],
    wholeSalePriceList: json["whole_sale_price_list"],
    retailPriceList: json["retail_price_list"],
    name: json["name"],
    designation: json["designation"],
    reportsTo: json["reports_to"],
    department: json["department"],
    dateOfBirth: json["date_of_birth"] == null
        ? null
        : DateTime.parse(json["date_of_birth"]),
    dateOfJoining: json["date_of_joining"] == null
        ? null
        : DateTime.parse(json["date_of_joining"]),
    image: json["image"],
    personalEmail: json["personal_email"],
    mobile: json["mobile"],
    defaultShift: json["default_shift"],
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "fiscal_years": fiscalYears == null
        ? []
        : List<dynamic>.from(fiscalYears!.map((x) => x)),
    "permissions": permissions == null
        ? []
        : List<dynamic>.from(permissions!.map((x) => x.toJson())),
    "reports": reports == null
        ? []
        : List<dynamic>.from(reports!.map((x) => x)),
    "approve": approve == null
        ? []
        : List<dynamic>.from(approve!.map((x) => x)),
    "token": token,
    "sales_person": salesPerson,
    "territory": territory,
    "price_list": priceList,
    "mrp_price_list": mrpPriceList,
    "whole_sale_price_list": wholeSalePriceList,
    "retail_price_list": retailPriceList,
    "name": name,
    "designation": designation,
    "reports_to": reportsTo,
    "department": department,
    "date_of_birth":
        "${dateOfBirth!.year.toString().padLeft(4, '0')}-${dateOfBirth!.month.toString().padLeft(2, '0')}-${dateOfBirth!.day.toString().padLeft(2, '0')}",
    "date_of_joining":
        "${dateOfJoining!.year.toString().padLeft(4, '0')}-${dateOfJoining!.month.toString().padLeft(2, '0')}-${dateOfJoining!.day.toString().padLeft(2, '0')}",
    "image": image,
    "personal_email": personalEmail,
    "mobile": mobile,
    "default_shift": defaultShift,
  };
}

class Permission {
  String? form;
  List<String>? permissions;

  Permission({this.form, this.permissions});

  Permission copyWith({String? form, List<String>? permissions}) => Permission(
    form: form ?? this.form,
    permissions: permissions ?? this.permissions,
  );

  factory Permission.fromJson(Map<String, dynamic> json) => Permission(
    form: json["form"],
    permissions: json["permissions"] == null
        ? []
        : List<String>.from(json["permissions"]!.map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "form": form,
    "permissions": permissions == null
        ? []
        : List<dynamic>.from(permissions!.map((x) => x)),
  };
}



