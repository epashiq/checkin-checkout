// To parse this JSON data, do
//
//     final employeeCheckInModel = employeeCheckInModelFromJson(jsonString);

import 'dart:convert';

EmployeeCheckInModel employeeCheckInModelFromJson(String str) => EmployeeCheckInModel.fromJson(json.decode(str));

String employeeCheckInModelToJson(EmployeeCheckInModel data) => json.encode(data.toJson());

class EmployeeCheckInModel {
    String? logType;
    DateTime? time;
    String? image;
    String? imageOdo;
    String? fileType;
    String? odometerValue;
    String? latitude;
    String? longitude;

    EmployeeCheckInModel({
        this.logType,
        this.time,
        this.image,
        this.imageOdo,
        this.fileType,
        this.odometerValue,
        this.latitude,
        this.longitude,
    });

    EmployeeCheckInModel copyWith({
        String? logType,
        DateTime? time,
        String? image,
        String? imageOdo,
        String? fileType,
        String? odometerValue,
        String? latitude,
        String? longitude,
    }) => 
        EmployeeCheckInModel(
            logType: logType ?? this.logType,
            time: time ?? this.time,
            image: image ?? this.image,
            imageOdo: imageOdo ?? this.imageOdo,
            fileType: fileType ?? this.fileType,
            odometerValue: odometerValue ?? this.odometerValue,
            latitude: latitude ?? this.latitude,
            longitude: longitude ?? this.longitude,
        );

    factory EmployeeCheckInModel.fromJson(Map<String, dynamic> json) => EmployeeCheckInModel(
        logType: json["log_type"],
        time: json["time"] == null ? null : DateTime.parse(json["time"]),
        image: json["image"],
        imageOdo: json["image_odo"],
        fileType: json["file_type"],
        odometerValue: json["odometer_value"],
        latitude: json["latitude"],
        longitude: json["longitude"],
    );

    Map<String, dynamic> toJson() => {
        "log_type": logType,
        "time": time?.toIso8601String(),
        "image": image,
        "image_odo": imageOdo,
        "file_type": fileType,
        "odometer_value": odometerValue,
        "latitude": latitude,
        "longitude": longitude,
    };
}
