part of 'check_in_out_bloc.dart';


@freezed
sealed class CheckInOutState with _$CheckInOutState {
  const factory CheckInOutState({
    required bool isLoading,
  required bool isCheckedIn,
    String? message,
    EmployeeCheckInModel? data,
    File? selectedImage,
    File? selectedOdoImage,
    String? selectedOdometer,
    DateTime? lastCheckIntime,
    DateTime? lastCheckOuttime,
  }) = _CheckInOutState;

  factory CheckInOutState.initial() {
    return const CheckInOutState(
      isLoading: false,
      isCheckedIn: false,
      message: null,
      data: null,
      selectedImage: null,
      selectedOdoImage: null,
      selectedOdometer: null,
      lastCheckIntime: null,
      lastCheckOuttime: null,
    );
  }
}
