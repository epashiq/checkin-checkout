part of 'profile_bloc.dart';


@freezed
sealed class ProfileState with _$ProfileState{
  const factory ProfileState({
    required bool isLoading,
    String? message,
    Message? user,
  }) = _ProfileState;

  factory ProfileState.initial(){
    return const ProfileState(isLoading: false,message: null,user: null);
  }


} 