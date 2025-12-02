import 'dart:developer';
import 'dart:io';

import 'package:bloc_test/model/employee_check_in_model.dart';
import 'package:bloc_test/services/check_in_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:image_picker/image_picker.dart';

part 'check_in_out_event.dart';
part 'check_in_out_state.dart';

part 'check_in_out_bloc.freezed.dart';


class CheckInOutBloc extends Bloc<CheckInOutEvent,CheckInOutState>{
  final CheckInService checkInService;
  final picker = ImagePicker();

  CheckInOutBloc(this.checkInService):super(CheckInOutState.initial()){
     on<PersonPickImageEvent>((event, emit) async {
      final picked = await picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 100,
      );

      if (picked != null) {
        final compressImg = await FlutterImageCompress.compressAndGetFile(
          picked.path,
          "${picked.path}_compressed.jpg",
          quality: 60,
        );
        emit(state.copyWith(selectedImage: File(compressImg!.path)));
      }
    });

    on<OdoPickOdoImageEvent>((event, emit) async {
      final picked = await picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 100,
      );

      if (picked != null) {
        final compressOdoImg = await FlutterImageCompress.compressAndGetFile(
          picked.path,
          '${picked.path}_compressed.jpg',
          quality: 60,
        );
        emit(state.copyWith(selectedOdoImage: File(compressOdoImg!.path)));
      }
    });

    on<OdometerEvent>((event, emit) {
      emit(state.copyWith(selectedOdometer: event.odometer));
    });

    on<EmployeeStatusEvent>((event, emit) async {
      emit(state.copyWith(isLoading: true));

      try {
        final status = await checkInService.getStatus();

        final msg = status.message;

        final isCurrentlyCheckedIn = msg!.currentStatus == 'IN';

        emit(
          state.copyWith(
            isLoading: false,
            isCheckedIn: isCurrentlyCheckedIn,
            lastCheckIntime: msg.checkInTime != null
                ? DateTime.tryParse(msg.checkInTime!)
                : null,
            lastCheckOuttime: msg.checkOutTime != null
                ? DateTime.tryParse(msg.checkOutTime!)
                : null,
          ),
        );
      } catch (e) {
        emit(
          state.copyWith(
            isLoading: false,
            message: e.toString().replaceFirst("Exception: ", ""),
          ),
        );
        log(e.toString());
      }
    });

    on<CheckinCheckoutEvent>((event, emit) async {
      emit(state.copyWith(isLoading: true, message: null));

      try {
        final imageBase64 = state.selectedImage != null
            ? await checkInService.imageToBase64(state.selectedImage!)
            : null;

        final odoImgBase64 = state.selectedOdoImage != null
            ? await checkInService.imageToBase64(state.selectedOdoImage!)
            : null;

        final nextLogType = state.isCheckedIn ? "OUT" : "IN";

        final model = EmployeeCheckInModel(
          logType: nextLogType,
          time: DateTime.now(),
          image: imageBase64,
          imageOdo: odoImgBase64,
          odometerValue: state.selectedOdometer,
          fileType: 'image',
          latitude: "10.12345",
          longitude: "76.54321",
        );

        final response = await checkInService.checkInOrOut(model);

        emit(
          state.copyWith(
            isLoading: false,
            isCheckedIn: nextLogType == "IN",
            message: "$nextLogType Success",
            data: response,
            lastCheckIntime: nextLogType == "IN"
                ? DateTime.now()
                : state.lastCheckIntime,
            lastCheckOuttime: nextLogType == "OUT"
                ? DateTime.now()
                : state.lastCheckOuttime,
            selectedImage: null,
            selectedOdoImage: null,
            selectedOdometer: null,
          ),
        );
      } catch (e) {
        emit(
          state.copyWith(
            isLoading: false,
            message: e.toString().replaceFirst("Exception: ", ""),
          ),
        );
      }
    });
  }

  
}