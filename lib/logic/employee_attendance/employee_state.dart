import 'dart:io';

import 'package:bloc_test/model/employee_check_in_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'employee_state.freezed.dart';

@freezed
class EmployeeState with _$EmployeeState {
  factory EmployeeState({
    @Default(false) bool isLoading,
    @Default(false) bool isCheckedIn,

    String? message,
    EmployeeCheckInModel? data,
    File? selectedImage,
    File? selectedOdoImage,
    String? selectedOdometer,
    DateTime? lastCheckIntime,
    DateTime? lastCheckOuttime,
  }) = _EmployeeState;
}
