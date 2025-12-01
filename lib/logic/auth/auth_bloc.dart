import 'dart:developer';

import 'package:bloc_test/logic/auth/auth_event.dart';
import 'package:bloc_test/logic/auth/auth_state.dart';
import 'package:bloc_test/services/auth_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthService authService;
  AuthBloc(this.authService) : super(AuthState()) {
    on<Login>((event, emit) async {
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
        log('login succesful');
      } catch (e) {
        emit(state.copyWith(isLoading: false));
      }
    });
    on<LogoutEvent>((event,emit)async{
      emit(state.copyWith(isLoading: true));

      try {
        await authService.logout();

        emit(state.copyWith(isLoading: true,user: null,token: null));

        log('Logout success');
      } catch (e) {
        emit(state.copyWith(isLoading: false));
        log('Logout failed $e');
      }

    });
  }
}
