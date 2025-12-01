class EmployeeStatusModel {
  final bool success;
  final StatusMessage? message;

  EmployeeStatusModel({
    required this.success,
    this.message,
  });

  factory EmployeeStatusModel.fromJson(Map<String, dynamic> json) {
    final msg = json['message'] ?? {};

    return EmployeeStatusModel(
      success: msg['success'] ?? false,
      message: msg['message'] != null
          ? StatusMessage.fromJson(msg['message'])
          : null,
    );
  }
}

class StatusMessage {
  final String? checkInTime;
  final String? checkOutTime;
  final String? currentStatus;

  StatusMessage({
    this.checkInTime,
    this.checkOutTime,
    this.currentStatus,
  });

  factory StatusMessage.fromJson(Map<String, dynamic> json) {
    return StatusMessage(
      checkInTime: json['check_in_time'],
      checkOutTime: json['check_out_time'],
      currentStatus: json['current_status'],
    );
  }
}
