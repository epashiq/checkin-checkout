part of 'check_in_out_bloc.dart';

@freezed  

sealed class CheckInOutEvent with _$CheckInOutEvent{

  const factory CheckInOutEvent.checkInOrOut() =  CheckinCheckoutEvent;

  const factory CheckInOutEvent.pickImage() = PersonPickImageEvent;

  const factory CheckInOutEvent.pickOdoImage() = OdoPickOdoImageEvent;

  const factory CheckInOutEvent.selectOdometer(String odometer) =
      OdometerEvent;

  const factory CheckInOutEvent.fetchEmployeeStatus() =
      EmployeeStatusEvent;
   
}