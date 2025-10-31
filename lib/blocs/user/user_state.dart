part of 'user_bloc.dart';

sealed class UserState extends Equatable {
  const UserState();

  @override
  List<Object> get props => [];
}

final class UserInitial extends UserState {}

class LoaddedUserInfoState extends UserState {
  final UserModel userModel;
  const LoaddedUserInfoState({required this.userModel});
  @override
  List<Object> get props => [userModel];
}

class LoadingUserState extends UserState {}

class ErrorUserState extends UserState {
  final String errorText;
  const ErrorUserState({required this.errorText});
}
