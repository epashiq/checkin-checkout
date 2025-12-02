import 'package:bloc_test/model/auth_model.dart';
import 'package:bloc_test/services/auth_hive_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_event.dart';
part 'profile_state.dart';
part 'profile_bloc.freezed.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final AuthHiveService authHiveService;
  ProfileBloc(this.authHiveService) : super(ProfileState.initial()) {
    on<GetProfileEvent>((event, emit) async {
      emit(state.copyWith(isLoading: true));

      try {
        final result = await authHiveService.getSavedProfile();

        if (result == null) {
          emit(
            state.copyWith(
              isLoading: false,
              message: "No Profile Found",
              user: null,
            ),
          );
          return;
        }

        final user = Message(
          name: result['name'],
          designation: result['designation'],
          reportsTo: result['reports_to'],
          department: result['department'],
          dateOfBirth: result['date_of_birth'] != null
              ? DateTime.parse(result['date_of_birth'])
              : null,
          dateOfJoining: result['date_of_joining'] != null
              ? DateTime.parse(result['date_of_joining'])
              : null,
        );

        emit(state.copyWith(isLoading: false, user: user));
      } catch (e) {
        emit(
          state.copyWith(isLoading: false, user: null, message: e.toString()),
        );
      }
    });
  }
}
