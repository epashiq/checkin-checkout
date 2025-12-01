
import 'dart:developer';
import 'dart:io';
import 'package:bloc_test/logic/employee_attendance/employee_event.dart';
import 'package:bloc_test/logic/employee_attendance/employee_state.dart';
import 'package:bloc_test/model/employee_check_in_model.dart';
import 'package:bloc_test/services/check_in_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class EmployeeBloc extends Bloc<EmployeeEvent, EmployeeState> {
  final CheckInService checkInService;
  final picker = ImagePicker();

  List<String> odometerList = ["1000", "2000", "3000"];

  EmployeeBloc(this.checkInService) : super(EmployeeState()) {
    on<PickImageEvent>((event, emit) async {
      final picked = await picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 80,
      );

      if (picked != null) {
        emit(state.copyWith(selectedImage: File(picked.path)));
      }
    });

    on<PickOdoImageEvent>((event, emit) async {
      final picked = await picker.pickImage(source: ImageSource.camera);

      if (picked != null) {
        emit(state.copyWith(selectedOdoImage: File(picked.path)));
      }
    });

    on<SelectOdometerEvent>((event, emit) {
      emit(state.copyWith(selectedOdometer: event.odometer));
    });

    on<FetchEmployeeStatusEvent>(fetchStatus);
    on<CheckInOrOutEvent>(checkInOrOut);
  }

  Future<void> fetchStatus(
    FetchEmployeeStatusEvent event,
    Emitter<EmployeeState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, message: null));

    try {
      final status = await checkInService.getStatus();

      final isCurrentlyCheckedIn =
          status.message?.currentStatus?.toUpperCase() == 'IN';

      DateTime? lastCheckIn;
      DateTime? lastCheckOut;

      if (status.message?.checkInTime != null) {
        lastCheckIn = DateTime.tryParse(status.message!.checkInTime!);
      }

      if (status.message?.checkOutTime != null) {
        lastCheckOut = DateTime.tryParse(status.message!.checkOutTime!);
      }

      emit(
        state.copyWith(
          isLoading: false,
          isCheckedIn: isCurrentlyCheckedIn,
          lastCheckIntime: lastCheckIn,
          lastCheckOuttime: lastCheckOut,
          data: state.data,
        ),
      );
    } catch (e) {
      log("Status Fetch Error: $e");
      emit(
        state.copyWith(
          isLoading: false,
          message: e.toString().replaceFirst('Exception: ', ''),
        ),
      );
    }
  }

  Future<void> checkInOrOut(
    CheckInOrOutEvent event,
    Emitter<EmployeeState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, message: null));

    try {
      String? imageBase64;
      String? imageOdoBase64;

      if (state.selectedImage != null) {
        imageBase64 = await checkInService.imageToBase64(state.selectedImage!);
      }

      if (state.selectedOdoImage != null) {
        imageOdoBase64 = await checkInService.imageToBase64(
          state.selectedOdoImage!,
        );
      }

      final nextLogType = state.isCheckedIn ? "OUT" : "IN";

      final model = EmployeeCheckInModel(
        logType: nextLogType,
        time: DateTime.now(),
        image: imageBase64,
        imageOdo: imageOdoBase64,
        odometerValue: state.selectedOdometer,
        fileType: "image",
        latitude: '10.12345',
        longitude: '76.54321',
      );

      final result = await checkInService.checkInOrOut(model);

      emit(
        state.copyWith(
          isLoading: false,
          isCheckedIn: nextLogType == "IN",
          message: "$nextLogType Success",
          data: result,
          lastCheckIntime:
              nextLogType == "IN" ? DateTime.now() : state.lastCheckIntime,
          lastCheckOuttime:
              nextLogType == "OUT" ? DateTime.now() : state.lastCheckOuttime,
          selectedImage: null,
          selectedOdoImage: null,
          selectedOdometer: null,
        ),
      );
    } catch (e) {
      log("Check In/Out Error: $e");
      final errorMessage = e.toString().replaceFirst('Exception: ', '');
      emit(
        state.copyWith(
          isLoading: false,
          message: errorMessage,
        ),
      );
    }
  }
}
