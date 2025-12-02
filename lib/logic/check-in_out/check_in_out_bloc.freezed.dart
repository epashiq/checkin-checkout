// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'check_in_out_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$CheckInOutEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() checkInOrOut,
    required TResult Function() pickImage,
    required TResult Function() pickOdoImage,
    required TResult Function(String odometer) selectOdometer,
    required TResult Function() fetchEmployeeStatus,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? checkInOrOut,
    TResult? Function()? pickImage,
    TResult? Function()? pickOdoImage,
    TResult? Function(String odometer)? selectOdometer,
    TResult? Function()? fetchEmployeeStatus,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? checkInOrOut,
    TResult Function()? pickImage,
    TResult Function()? pickOdoImage,
    TResult Function(String odometer)? selectOdometer,
    TResult Function()? fetchEmployeeStatus,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(CheckinCheckoutEvent value) checkInOrOut,
    required TResult Function(PersonPickImageEvent value) pickImage,
    required TResult Function(OdoPickOdoImageEvent value) pickOdoImage,
    required TResult Function(OdometerEvent value) selectOdometer,
    required TResult Function(EmployeeStatusEvent value) fetchEmployeeStatus,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(CheckinCheckoutEvent value)? checkInOrOut,
    TResult? Function(PersonPickImageEvent value)? pickImage,
    TResult? Function(OdoPickOdoImageEvent value)? pickOdoImage,
    TResult? Function(OdometerEvent value)? selectOdometer,
    TResult? Function(EmployeeStatusEvent value)? fetchEmployeeStatus,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(CheckinCheckoutEvent value)? checkInOrOut,
    TResult Function(PersonPickImageEvent value)? pickImage,
    TResult Function(OdoPickOdoImageEvent value)? pickOdoImage,
    TResult Function(OdometerEvent value)? selectOdometer,
    TResult Function(EmployeeStatusEvent value)? fetchEmployeeStatus,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CheckInOutEventCopyWith<$Res> {
  factory $CheckInOutEventCopyWith(
          CheckInOutEvent value, $Res Function(CheckInOutEvent) then) =
      _$CheckInOutEventCopyWithImpl<$Res, CheckInOutEvent>;
}

/// @nodoc
class _$CheckInOutEventCopyWithImpl<$Res, $Val extends CheckInOutEvent>
    implements $CheckInOutEventCopyWith<$Res> {
  _$CheckInOutEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$CheckinCheckoutEventImplCopyWith<$Res> {
  factory _$$CheckinCheckoutEventImplCopyWith(_$CheckinCheckoutEventImpl value,
          $Res Function(_$CheckinCheckoutEventImpl) then) =
      __$$CheckinCheckoutEventImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$CheckinCheckoutEventImplCopyWithImpl<$Res>
    extends _$CheckInOutEventCopyWithImpl<$Res, _$CheckinCheckoutEventImpl>
    implements _$$CheckinCheckoutEventImplCopyWith<$Res> {
  __$$CheckinCheckoutEventImplCopyWithImpl(_$CheckinCheckoutEventImpl _value,
      $Res Function(_$CheckinCheckoutEventImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$CheckinCheckoutEventImpl implements CheckinCheckoutEvent {
  const _$CheckinCheckoutEventImpl();

  @override
  String toString() {
    return 'CheckInOutEvent.checkInOrOut()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CheckinCheckoutEventImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() checkInOrOut,
    required TResult Function() pickImage,
    required TResult Function() pickOdoImage,
    required TResult Function(String odometer) selectOdometer,
    required TResult Function() fetchEmployeeStatus,
  }) {
    return checkInOrOut();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? checkInOrOut,
    TResult? Function()? pickImage,
    TResult? Function()? pickOdoImage,
    TResult? Function(String odometer)? selectOdometer,
    TResult? Function()? fetchEmployeeStatus,
  }) {
    return checkInOrOut?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? checkInOrOut,
    TResult Function()? pickImage,
    TResult Function()? pickOdoImage,
    TResult Function(String odometer)? selectOdometer,
    TResult Function()? fetchEmployeeStatus,
    required TResult orElse(),
  }) {
    if (checkInOrOut != null) {
      return checkInOrOut();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(CheckinCheckoutEvent value) checkInOrOut,
    required TResult Function(PersonPickImageEvent value) pickImage,
    required TResult Function(OdoPickOdoImageEvent value) pickOdoImage,
    required TResult Function(OdometerEvent value) selectOdometer,
    required TResult Function(EmployeeStatusEvent value) fetchEmployeeStatus,
  }) {
    return checkInOrOut(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(CheckinCheckoutEvent value)? checkInOrOut,
    TResult? Function(PersonPickImageEvent value)? pickImage,
    TResult? Function(OdoPickOdoImageEvent value)? pickOdoImage,
    TResult? Function(OdometerEvent value)? selectOdometer,
    TResult? Function(EmployeeStatusEvent value)? fetchEmployeeStatus,
  }) {
    return checkInOrOut?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(CheckinCheckoutEvent value)? checkInOrOut,
    TResult Function(PersonPickImageEvent value)? pickImage,
    TResult Function(OdoPickOdoImageEvent value)? pickOdoImage,
    TResult Function(OdometerEvent value)? selectOdometer,
    TResult Function(EmployeeStatusEvent value)? fetchEmployeeStatus,
    required TResult orElse(),
  }) {
    if (checkInOrOut != null) {
      return checkInOrOut(this);
    }
    return orElse();
  }
}

abstract class CheckinCheckoutEvent implements CheckInOutEvent {
  const factory CheckinCheckoutEvent() = _$CheckinCheckoutEventImpl;
}

/// @nodoc
abstract class _$$PersonPickImageEventImplCopyWith<$Res> {
  factory _$$PersonPickImageEventImplCopyWith(_$PersonPickImageEventImpl value,
          $Res Function(_$PersonPickImageEventImpl) then) =
      __$$PersonPickImageEventImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$PersonPickImageEventImplCopyWithImpl<$Res>
    extends _$CheckInOutEventCopyWithImpl<$Res, _$PersonPickImageEventImpl>
    implements _$$PersonPickImageEventImplCopyWith<$Res> {
  __$$PersonPickImageEventImplCopyWithImpl(_$PersonPickImageEventImpl _value,
      $Res Function(_$PersonPickImageEventImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$PersonPickImageEventImpl implements PersonPickImageEvent {
  const _$PersonPickImageEventImpl();

  @override
  String toString() {
    return 'CheckInOutEvent.pickImage()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PersonPickImageEventImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() checkInOrOut,
    required TResult Function() pickImage,
    required TResult Function() pickOdoImage,
    required TResult Function(String odometer) selectOdometer,
    required TResult Function() fetchEmployeeStatus,
  }) {
    return pickImage();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? checkInOrOut,
    TResult? Function()? pickImage,
    TResult? Function()? pickOdoImage,
    TResult? Function(String odometer)? selectOdometer,
    TResult? Function()? fetchEmployeeStatus,
  }) {
    return pickImage?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? checkInOrOut,
    TResult Function()? pickImage,
    TResult Function()? pickOdoImage,
    TResult Function(String odometer)? selectOdometer,
    TResult Function()? fetchEmployeeStatus,
    required TResult orElse(),
  }) {
    if (pickImage != null) {
      return pickImage();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(CheckinCheckoutEvent value) checkInOrOut,
    required TResult Function(PersonPickImageEvent value) pickImage,
    required TResult Function(OdoPickOdoImageEvent value) pickOdoImage,
    required TResult Function(OdometerEvent value) selectOdometer,
    required TResult Function(EmployeeStatusEvent value) fetchEmployeeStatus,
  }) {
    return pickImage(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(CheckinCheckoutEvent value)? checkInOrOut,
    TResult? Function(PersonPickImageEvent value)? pickImage,
    TResult? Function(OdoPickOdoImageEvent value)? pickOdoImage,
    TResult? Function(OdometerEvent value)? selectOdometer,
    TResult? Function(EmployeeStatusEvent value)? fetchEmployeeStatus,
  }) {
    return pickImage?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(CheckinCheckoutEvent value)? checkInOrOut,
    TResult Function(PersonPickImageEvent value)? pickImage,
    TResult Function(OdoPickOdoImageEvent value)? pickOdoImage,
    TResult Function(OdometerEvent value)? selectOdometer,
    TResult Function(EmployeeStatusEvent value)? fetchEmployeeStatus,
    required TResult orElse(),
  }) {
    if (pickImage != null) {
      return pickImage(this);
    }
    return orElse();
  }
}

abstract class PersonPickImageEvent implements CheckInOutEvent {
  const factory PersonPickImageEvent() = _$PersonPickImageEventImpl;
}

/// @nodoc
abstract class _$$OdoPickOdoImageEventImplCopyWith<$Res> {
  factory _$$OdoPickOdoImageEventImplCopyWith(_$OdoPickOdoImageEventImpl value,
          $Res Function(_$OdoPickOdoImageEventImpl) then) =
      __$$OdoPickOdoImageEventImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$OdoPickOdoImageEventImplCopyWithImpl<$Res>
    extends _$CheckInOutEventCopyWithImpl<$Res, _$OdoPickOdoImageEventImpl>
    implements _$$OdoPickOdoImageEventImplCopyWith<$Res> {
  __$$OdoPickOdoImageEventImplCopyWithImpl(_$OdoPickOdoImageEventImpl _value,
      $Res Function(_$OdoPickOdoImageEventImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$OdoPickOdoImageEventImpl implements OdoPickOdoImageEvent {
  const _$OdoPickOdoImageEventImpl();

  @override
  String toString() {
    return 'CheckInOutEvent.pickOdoImage()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OdoPickOdoImageEventImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() checkInOrOut,
    required TResult Function() pickImage,
    required TResult Function() pickOdoImage,
    required TResult Function(String odometer) selectOdometer,
    required TResult Function() fetchEmployeeStatus,
  }) {
    return pickOdoImage();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? checkInOrOut,
    TResult? Function()? pickImage,
    TResult? Function()? pickOdoImage,
    TResult? Function(String odometer)? selectOdometer,
    TResult? Function()? fetchEmployeeStatus,
  }) {
    return pickOdoImage?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? checkInOrOut,
    TResult Function()? pickImage,
    TResult Function()? pickOdoImage,
    TResult Function(String odometer)? selectOdometer,
    TResult Function()? fetchEmployeeStatus,
    required TResult orElse(),
  }) {
    if (pickOdoImage != null) {
      return pickOdoImage();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(CheckinCheckoutEvent value) checkInOrOut,
    required TResult Function(PersonPickImageEvent value) pickImage,
    required TResult Function(OdoPickOdoImageEvent value) pickOdoImage,
    required TResult Function(OdometerEvent value) selectOdometer,
    required TResult Function(EmployeeStatusEvent value) fetchEmployeeStatus,
  }) {
    return pickOdoImage(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(CheckinCheckoutEvent value)? checkInOrOut,
    TResult? Function(PersonPickImageEvent value)? pickImage,
    TResult? Function(OdoPickOdoImageEvent value)? pickOdoImage,
    TResult? Function(OdometerEvent value)? selectOdometer,
    TResult? Function(EmployeeStatusEvent value)? fetchEmployeeStatus,
  }) {
    return pickOdoImage?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(CheckinCheckoutEvent value)? checkInOrOut,
    TResult Function(PersonPickImageEvent value)? pickImage,
    TResult Function(OdoPickOdoImageEvent value)? pickOdoImage,
    TResult Function(OdometerEvent value)? selectOdometer,
    TResult Function(EmployeeStatusEvent value)? fetchEmployeeStatus,
    required TResult orElse(),
  }) {
    if (pickOdoImage != null) {
      return pickOdoImage(this);
    }
    return orElse();
  }
}

abstract class OdoPickOdoImageEvent implements CheckInOutEvent {
  const factory OdoPickOdoImageEvent() = _$OdoPickOdoImageEventImpl;
}

/// @nodoc
abstract class _$$OdometerEventImplCopyWith<$Res> {
  factory _$$OdometerEventImplCopyWith(
          _$OdometerEventImpl value, $Res Function(_$OdometerEventImpl) then) =
      __$$OdometerEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String odometer});
}

/// @nodoc
class __$$OdometerEventImplCopyWithImpl<$Res>
    extends _$CheckInOutEventCopyWithImpl<$Res, _$OdometerEventImpl>
    implements _$$OdometerEventImplCopyWith<$Res> {
  __$$OdometerEventImplCopyWithImpl(
      _$OdometerEventImpl _value, $Res Function(_$OdometerEventImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? odometer = null,
  }) {
    return _then(_$OdometerEventImpl(
      null == odometer
          ? _value.odometer
          : odometer // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$OdometerEventImpl implements OdometerEvent {
  const _$OdometerEventImpl(this.odometer);

  @override
  final String odometer;

  @override
  String toString() {
    return 'CheckInOutEvent.selectOdometer(odometer: $odometer)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OdometerEventImpl &&
            (identical(other.odometer, odometer) ||
                other.odometer == odometer));
  }

  @override
  int get hashCode => Object.hash(runtimeType, odometer);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$OdometerEventImplCopyWith<_$OdometerEventImpl> get copyWith =>
      __$$OdometerEventImplCopyWithImpl<_$OdometerEventImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() checkInOrOut,
    required TResult Function() pickImage,
    required TResult Function() pickOdoImage,
    required TResult Function(String odometer) selectOdometer,
    required TResult Function() fetchEmployeeStatus,
  }) {
    return selectOdometer(odometer);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? checkInOrOut,
    TResult? Function()? pickImage,
    TResult? Function()? pickOdoImage,
    TResult? Function(String odometer)? selectOdometer,
    TResult? Function()? fetchEmployeeStatus,
  }) {
    return selectOdometer?.call(odometer);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? checkInOrOut,
    TResult Function()? pickImage,
    TResult Function()? pickOdoImage,
    TResult Function(String odometer)? selectOdometer,
    TResult Function()? fetchEmployeeStatus,
    required TResult orElse(),
  }) {
    if (selectOdometer != null) {
      return selectOdometer(odometer);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(CheckinCheckoutEvent value) checkInOrOut,
    required TResult Function(PersonPickImageEvent value) pickImage,
    required TResult Function(OdoPickOdoImageEvent value) pickOdoImage,
    required TResult Function(OdometerEvent value) selectOdometer,
    required TResult Function(EmployeeStatusEvent value) fetchEmployeeStatus,
  }) {
    return selectOdometer(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(CheckinCheckoutEvent value)? checkInOrOut,
    TResult? Function(PersonPickImageEvent value)? pickImage,
    TResult? Function(OdoPickOdoImageEvent value)? pickOdoImage,
    TResult? Function(OdometerEvent value)? selectOdometer,
    TResult? Function(EmployeeStatusEvent value)? fetchEmployeeStatus,
  }) {
    return selectOdometer?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(CheckinCheckoutEvent value)? checkInOrOut,
    TResult Function(PersonPickImageEvent value)? pickImage,
    TResult Function(OdoPickOdoImageEvent value)? pickOdoImage,
    TResult Function(OdometerEvent value)? selectOdometer,
    TResult Function(EmployeeStatusEvent value)? fetchEmployeeStatus,
    required TResult orElse(),
  }) {
    if (selectOdometer != null) {
      return selectOdometer(this);
    }
    return orElse();
  }
}

abstract class OdometerEvent implements CheckInOutEvent {
  const factory OdometerEvent(final String odometer) = _$OdometerEventImpl;

  String get odometer;
  @JsonKey(ignore: true)
  _$$OdometerEventImplCopyWith<_$OdometerEventImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$EmployeeStatusEventImplCopyWith<$Res> {
  factory _$$EmployeeStatusEventImplCopyWith(_$EmployeeStatusEventImpl value,
          $Res Function(_$EmployeeStatusEventImpl) then) =
      __$$EmployeeStatusEventImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$EmployeeStatusEventImplCopyWithImpl<$Res>
    extends _$CheckInOutEventCopyWithImpl<$Res, _$EmployeeStatusEventImpl>
    implements _$$EmployeeStatusEventImplCopyWith<$Res> {
  __$$EmployeeStatusEventImplCopyWithImpl(_$EmployeeStatusEventImpl _value,
      $Res Function(_$EmployeeStatusEventImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$EmployeeStatusEventImpl implements EmployeeStatusEvent {
  const _$EmployeeStatusEventImpl();

  @override
  String toString() {
    return 'CheckInOutEvent.fetchEmployeeStatus()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EmployeeStatusEventImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() checkInOrOut,
    required TResult Function() pickImage,
    required TResult Function() pickOdoImage,
    required TResult Function(String odometer) selectOdometer,
    required TResult Function() fetchEmployeeStatus,
  }) {
    return fetchEmployeeStatus();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? checkInOrOut,
    TResult? Function()? pickImage,
    TResult? Function()? pickOdoImage,
    TResult? Function(String odometer)? selectOdometer,
    TResult? Function()? fetchEmployeeStatus,
  }) {
    return fetchEmployeeStatus?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? checkInOrOut,
    TResult Function()? pickImage,
    TResult Function()? pickOdoImage,
    TResult Function(String odometer)? selectOdometer,
    TResult Function()? fetchEmployeeStatus,
    required TResult orElse(),
  }) {
    if (fetchEmployeeStatus != null) {
      return fetchEmployeeStatus();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(CheckinCheckoutEvent value) checkInOrOut,
    required TResult Function(PersonPickImageEvent value) pickImage,
    required TResult Function(OdoPickOdoImageEvent value) pickOdoImage,
    required TResult Function(OdometerEvent value) selectOdometer,
    required TResult Function(EmployeeStatusEvent value) fetchEmployeeStatus,
  }) {
    return fetchEmployeeStatus(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(CheckinCheckoutEvent value)? checkInOrOut,
    TResult? Function(PersonPickImageEvent value)? pickImage,
    TResult? Function(OdoPickOdoImageEvent value)? pickOdoImage,
    TResult? Function(OdometerEvent value)? selectOdometer,
    TResult? Function(EmployeeStatusEvent value)? fetchEmployeeStatus,
  }) {
    return fetchEmployeeStatus?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(CheckinCheckoutEvent value)? checkInOrOut,
    TResult Function(PersonPickImageEvent value)? pickImage,
    TResult Function(OdoPickOdoImageEvent value)? pickOdoImage,
    TResult Function(OdometerEvent value)? selectOdometer,
    TResult Function(EmployeeStatusEvent value)? fetchEmployeeStatus,
    required TResult orElse(),
  }) {
    if (fetchEmployeeStatus != null) {
      return fetchEmployeeStatus(this);
    }
    return orElse();
  }
}

abstract class EmployeeStatusEvent implements CheckInOutEvent {
  const factory EmployeeStatusEvent() = _$EmployeeStatusEventImpl;
}

/// @nodoc
mixin _$CheckInOutState {
  bool get isLoading => throw _privateConstructorUsedError;
  bool get isCheckedIn => throw _privateConstructorUsedError;
  String? get message => throw _privateConstructorUsedError;
  EmployeeCheckInModel? get data => throw _privateConstructorUsedError;
  File? get selectedImage => throw _privateConstructorUsedError;
  File? get selectedOdoImage => throw _privateConstructorUsedError;
  String? get selectedOdometer => throw _privateConstructorUsedError;
  DateTime? get lastCheckIntime => throw _privateConstructorUsedError;
  DateTime? get lastCheckOuttime => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $CheckInOutStateCopyWith<CheckInOutState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CheckInOutStateCopyWith<$Res> {
  factory $CheckInOutStateCopyWith(
          CheckInOutState value, $Res Function(CheckInOutState) then) =
      _$CheckInOutStateCopyWithImpl<$Res, CheckInOutState>;
  @useResult
  $Res call(
      {bool isLoading,
      bool isCheckedIn,
      String? message,
      EmployeeCheckInModel? data,
      File? selectedImage,
      File? selectedOdoImage,
      String? selectedOdometer,
      DateTime? lastCheckIntime,
      DateTime? lastCheckOuttime});
}

/// @nodoc
class _$CheckInOutStateCopyWithImpl<$Res, $Val extends CheckInOutState>
    implements $CheckInOutStateCopyWith<$Res> {
  _$CheckInOutStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isCheckedIn = null,
    Object? message = freezed,
    Object? data = freezed,
    Object? selectedImage = freezed,
    Object? selectedOdoImage = freezed,
    Object? selectedOdometer = freezed,
    Object? lastCheckIntime = freezed,
    Object? lastCheckOuttime = freezed,
  }) {
    return _then(_value.copyWith(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isCheckedIn: null == isCheckedIn
          ? _value.isCheckedIn
          : isCheckedIn // ignore: cast_nullable_to_non_nullable
              as bool,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as EmployeeCheckInModel?,
      selectedImage: freezed == selectedImage
          ? _value.selectedImage
          : selectedImage // ignore: cast_nullable_to_non_nullable
              as File?,
      selectedOdoImage: freezed == selectedOdoImage
          ? _value.selectedOdoImage
          : selectedOdoImage // ignore: cast_nullable_to_non_nullable
              as File?,
      selectedOdometer: freezed == selectedOdometer
          ? _value.selectedOdometer
          : selectedOdometer // ignore: cast_nullable_to_non_nullable
              as String?,
      lastCheckIntime: freezed == lastCheckIntime
          ? _value.lastCheckIntime
          : lastCheckIntime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      lastCheckOuttime: freezed == lastCheckOuttime
          ? _value.lastCheckOuttime
          : lastCheckOuttime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CheckInOutStateImplCopyWith<$Res>
    implements $CheckInOutStateCopyWith<$Res> {
  factory _$$CheckInOutStateImplCopyWith(_$CheckInOutStateImpl value,
          $Res Function(_$CheckInOutStateImpl) then) =
      __$$CheckInOutStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      bool isCheckedIn,
      String? message,
      EmployeeCheckInModel? data,
      File? selectedImage,
      File? selectedOdoImage,
      String? selectedOdometer,
      DateTime? lastCheckIntime,
      DateTime? lastCheckOuttime});
}

/// @nodoc
class __$$CheckInOutStateImplCopyWithImpl<$Res>
    extends _$CheckInOutStateCopyWithImpl<$Res, _$CheckInOutStateImpl>
    implements _$$CheckInOutStateImplCopyWith<$Res> {
  __$$CheckInOutStateImplCopyWithImpl(
      _$CheckInOutStateImpl _value, $Res Function(_$CheckInOutStateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isCheckedIn = null,
    Object? message = freezed,
    Object? data = freezed,
    Object? selectedImage = freezed,
    Object? selectedOdoImage = freezed,
    Object? selectedOdometer = freezed,
    Object? lastCheckIntime = freezed,
    Object? lastCheckOuttime = freezed,
  }) {
    return _then(_$CheckInOutStateImpl(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isCheckedIn: null == isCheckedIn
          ? _value.isCheckedIn
          : isCheckedIn // ignore: cast_nullable_to_non_nullable
              as bool,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as EmployeeCheckInModel?,
      selectedImage: freezed == selectedImage
          ? _value.selectedImage
          : selectedImage // ignore: cast_nullable_to_non_nullable
              as File?,
      selectedOdoImage: freezed == selectedOdoImage
          ? _value.selectedOdoImage
          : selectedOdoImage // ignore: cast_nullable_to_non_nullable
              as File?,
      selectedOdometer: freezed == selectedOdometer
          ? _value.selectedOdometer
          : selectedOdometer // ignore: cast_nullable_to_non_nullable
              as String?,
      lastCheckIntime: freezed == lastCheckIntime
          ? _value.lastCheckIntime
          : lastCheckIntime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      lastCheckOuttime: freezed == lastCheckOuttime
          ? _value.lastCheckOuttime
          : lastCheckOuttime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc

class _$CheckInOutStateImpl implements _CheckInOutState {
  const _$CheckInOutStateImpl(
      {required this.isLoading,
      required this.isCheckedIn,
      this.message,
      this.data,
      this.selectedImage,
      this.selectedOdoImage,
      this.selectedOdometer,
      this.lastCheckIntime,
      this.lastCheckOuttime});

  @override
  final bool isLoading;
  @override
  final bool isCheckedIn;
  @override
  final String? message;
  @override
  final EmployeeCheckInModel? data;
  @override
  final File? selectedImage;
  @override
  final File? selectedOdoImage;
  @override
  final String? selectedOdometer;
  @override
  final DateTime? lastCheckIntime;
  @override
  final DateTime? lastCheckOuttime;

  @override
  String toString() {
    return 'CheckInOutState(isLoading: $isLoading, isCheckedIn: $isCheckedIn, message: $message, data: $data, selectedImage: $selectedImage, selectedOdoImage: $selectedOdoImage, selectedOdometer: $selectedOdometer, lastCheckIntime: $lastCheckIntime, lastCheckOuttime: $lastCheckOuttime)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CheckInOutStateImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isCheckedIn, isCheckedIn) ||
                other.isCheckedIn == isCheckedIn) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.data, data) || other.data == data) &&
            (identical(other.selectedImage, selectedImage) ||
                other.selectedImage == selectedImage) &&
            (identical(other.selectedOdoImage, selectedOdoImage) ||
                other.selectedOdoImage == selectedOdoImage) &&
            (identical(other.selectedOdometer, selectedOdometer) ||
                other.selectedOdometer == selectedOdometer) &&
            (identical(other.lastCheckIntime, lastCheckIntime) ||
                other.lastCheckIntime == lastCheckIntime) &&
            (identical(other.lastCheckOuttime, lastCheckOuttime) ||
                other.lastCheckOuttime == lastCheckOuttime));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      isLoading,
      isCheckedIn,
      message,
      data,
      selectedImage,
      selectedOdoImage,
      selectedOdometer,
      lastCheckIntime,
      lastCheckOuttime);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CheckInOutStateImplCopyWith<_$CheckInOutStateImpl> get copyWith =>
      __$$CheckInOutStateImplCopyWithImpl<_$CheckInOutStateImpl>(
          this, _$identity);
}

abstract class _CheckInOutState implements CheckInOutState {
  const factory _CheckInOutState(
      {required final bool isLoading,
      required final bool isCheckedIn,
      final String? message,
      final EmployeeCheckInModel? data,
      final File? selectedImage,
      final File? selectedOdoImage,
      final String? selectedOdometer,
      final DateTime? lastCheckIntime,
      final DateTime? lastCheckOuttime}) = _$CheckInOutStateImpl;

  @override
  bool get isLoading;
  @override
  bool get isCheckedIn;
  @override
  String? get message;
  @override
  EmployeeCheckInModel? get data;
  @override
  File? get selectedImage;
  @override
  File? get selectedOdoImage;
  @override
  String? get selectedOdometer;
  @override
  DateTime? get lastCheckIntime;
  @override
  DateTime? get lastCheckOuttime;
  @override
  @JsonKey(ignore: true)
  _$$CheckInOutStateImplCopyWith<_$CheckInOutStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
