// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'signup_bloc.dart';

class SignupState extends Equatable {
  const SignupState();

  @override
  List<Object> get props => [];
}

class LoadingSignupState extends SignupState {
  final bool isloading;
  const LoadingSignupState({required this.isloading});
  @override
  List<Object> get props => [isloading];
}

class InitialSignupState extends SignupState {}

class LoaddedSignupState extends SignupState {}

class ErrorSignupState extends SignupState {
  final String error;
  const ErrorSignupState({
    required this.error,
  });
}
