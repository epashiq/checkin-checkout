abstract class EmployeeEvent {}

class CheckInOrOutEvent extends EmployeeEvent {}

class PickImageEvent extends EmployeeEvent {}

class SelectOdometerEvent extends EmployeeEvent {
  final String odometer;
  SelectOdometerEvent(this.odometer);
}

class PickOdoImageEvent extends EmployeeEvent {}

class FetchEmployeeStatusEvent extends EmployeeEvent{}
