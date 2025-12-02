// import 'dart:developer';

// import 'package:bloc_test/logic/auth/auth_event.dart';
// import 'package:bloc_test/logic/auth/auth_state.dart';
// import 'package:bloc_test/services/auth_service.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';

// class AuthBloc extends Bloc<AuthEvent, AuthState> {
//   final AuthService authService;
//   AuthBloc(this.authService) : super(AuthState()) {
//     on<Login>((event, emit) async {
//       emit(state.copyWith(isLoading: true));

//       try {
//         final result = await authService.login(event.userName, event.password);

//         emit(
//           state.copyWith(
//             isLoading: false,
//             user: result,
//             token: result.message!.token,
//           ),
//         );
//         log('login succesful');
//       } catch (e) {
//         emit(state.copyWith(isLoading: false));
//       }
//     });
//     on<LogoutEvent>((event, emit) async {
//       emit(state.copyWith(isLoading: true));

//       try {
//         await authService.logout();

//         emit(state.copyWith(isLoading: true, user: null, token: null));

//         log('Logout success');
//         ScaffoldMessenger.of(
//           event.context,
//         ).showSnackBar(SnackBar(content: Text('logout success')));
//       } catch (e) {
//         emit(state.copyWith(isLoading: false));
//         log('Logout failed $e');
//            ScaffoldMessenger.of(
//           event.context,
//         ).showSnackBar(SnackBar(content: Text('logout failed')));
//       }
//     });
//   }
// }
import 'dart:developer';

import 'package:bloc_test/model/auth_model.dart';
import 'package:bloc_test/services/auth_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_state.dart';
part 'auth_event.dart';
part 'auth_bloc.freezed.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthService authService;
  AuthBloc(this.authService) : super(AuthState.initial()) {
    on<LoginEvent>((event, emit) async {
      emit(state.copyWith(isLoading: true));

      try {
        final result = await authService.login(event.userName, event.password);

        emit(
          state.copyWith(
            isLoading: false,
            user: result,
            token: result.message!.token,
          ),
        );
      } catch (e) {
        emit(state.copyWith(isLoading: false));
        log(e.toString());
      }
    });

    on<LogoutEvent>((event, emit) async {
      emit(state.copyWith(isLoading: true));

      try {
        await authService.logout();

        emit(state.copyWith(isLoading: true, user: null, token: null));

        Fluttertoast.showToast(msg: 'logout success');

        log('Logout success');
      } catch (e) {
        emit(state.copyWith(isLoading: false));
        Fluttertoast.showToast(msg: 'logout failed');

        log('Logout failed $e');
      }
    });
  }
}
