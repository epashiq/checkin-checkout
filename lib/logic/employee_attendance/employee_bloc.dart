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

    on<CheckinEvent>(onCheckin);

    on<CheckOutEvent>(onCheckout);

    on<FetchEmployeeStatusEvent>((event, emit) async {
      emit(state.copyWith(isLoading: false, message: null));
      try {
        final statusData = await checkInService.getStatus();

        emit(
          state.copyWith(
            isCheckedIn: statusData.logType == "IN",
            lastCheckIntime: statusData.logType == "IN"
                ? statusData.time
                : state.lastCheckIntime,
            lastCheckOuttime: statusData.logType == "OUT"
                ? statusData.time
                : state.lastCheckOuttime,
            data: statusData,
            isLoading: false,
          ),
        );
        log("Employee Status Updated: $statusData");
      } catch (e) {
        emit(
          state.copyWith(isLoading: false, message: "Error fetching status"),
        );
        log("Status Fetch Error: $e");
      }
    });

    // on<CheckinEvent>((event, emit) async {
    //   emit(state.copyWith(isLoading: true));

    //   final model = EmployeeCheckInModel(
    //     logType: "IN",
    //     time: DateTime.now(),
    //     image: state.data!.image,
    //     imageOdo: state.data!.imageOdo,
    //     odometerValue: state.data!.odometerValue,
    //     latitude: state.data!.latitude?.toString(),
    //     longitude: state.data!.longitude?.toString(),
    //     fileType: "image",
    //   );

    //   await checkInService.checkIn(model);

    //   emit(state.copyWith(isLoading: false, message: "Check In Success"));
    // });

    // on<CheckOutEvent>((event, emit) async {
    //   emit(state.copyWith(isLoading: true));

    //   final model = EmployeeCheckInModel(
    //     logType: "Out ",
    //     time: DateTime.now(),
    //     image: state.data!.image,
    //     imageOdo: state.data!.imageOdo,
    //     odometerValue: state.data!.odometerValue,
    //     latitude: state.data!.latitude?.toString(),
    //     longitude: state.data!.longitude?.toString(),
    //     fileType: "image",
    //   );

    //   await checkInService.checkOut(model);
    //   emit(state.copyWith(isLoading: false, message: 'Check out success'));
    // });
  }
  Future<void> onCheckin(
    CheckinEvent event,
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

      final model = EmployeeCheckInModel(
        logType: "IN",
        time: DateTime.now(),
        image: imageBase64,
        imageOdo: imageOdoBase64,
        odometerValue: state.selectedOdometer,
        fileType: "image",
        latitude: '10.12345',
        longitude: '76.54321',
      );

      log("🚀 Check-In Payload:");
      log("Log Type: ${model.logType}");
      log("Time: ${model.time}");
      log("Odometer: ${model.odometerValue}");
      log("Image: ${model.image != null ? 'Yes' : 'No'}");
      log("Odometer Image: ${model.imageOdo != null ? 'Yes' : 'No'}");

      final result = await checkInService.checkIn(model);

      log(" Check-In Response: ${result.toString()}");

      emit(
        state.copyWith(
          isLoading: false,
          isCheckedIn: true,
          message: "Check In Success ",
          data: result,
          lastCheckIntime: DateTime.now(),
          
        ),
      );
    } catch (e) {
      log("Check In Error: $e");
      emit(state.copyWith(isLoading: false));
    }
  }

  Future<void> onCheckout(
    CheckOutEvent event,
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

      final model = EmployeeCheckInModel(
        logType: "OUT",
        time: DateTime.now(),
        image: imageBase64,
        imageOdo: imageOdoBase64,
        odometerValue: state.selectedOdometer,

        fileType: "image",
      );

      final result = await checkInService.checkOut(model);

      emit(
        state.copyWith(
          isLoading: false,
          isCheckedIn: false,
          message: "Check Out Success",
          data: result,
          selectedImage: null,
          selectedOdoImage: null,
          selectedOdometer: null,
          lastCheckOuttime: DateTime.now(),
        ),
      );
    } catch (e) {
      log("Check out Error: $e");
      emit(state.copyWith(isLoading: false));
    }
  }
}
