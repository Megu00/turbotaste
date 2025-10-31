// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'signup_bloc.dart';

class SignupEvent extends Equatable {
  const SignupEvent();

  @override
  List<Object> get props => [];
}

class AddSignupEvent extends SignupEvent {
  final String userName;
  final String userEmail;
  final String userPass;
  const AddSignupEvent(
      {required this.userEmail,
      required this.userPass,
      required this.userName});
  @override
  List<Object> get props => [userEmail, userPass];
}
