part of 'user_bloc.dart';

sealed class UserEvent extends Equatable {
  const UserEvent();

  @override
  List<Object> get props => [];
}

class GetUserInfoEevent extends UserEvent {
  final String userdocId;
  const GetUserInfoEevent({required this.userdocId});
  @override
  List<Object> get props => [userdocId];
}
