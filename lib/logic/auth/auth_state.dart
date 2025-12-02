// import 'package:bloc_test/model/auth_model.dart';
// import 'package:freezed_annotation/freezed_annotation.dart';

// part 'auth_state.freezed.dart';

// @freezed
// class AuthState with _$AuthState {
//   const factory AuthState({
//     @Default(false) bool isLoading,
//     AuthModel? user,
//     String? token,
//   }) = _AuthState;
// }

part of 'auth_bloc.dart';
@freezed
sealed class AuthState with _$AuthState{

  const factory AuthState({
    required bool isLoading,
    AuthModel? user,
    String? token,
  }) = _AuthState;

   factory AuthState.initial(){

    return const AuthState(isLoading: false,user: null,token: null);
  }
}
