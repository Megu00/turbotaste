// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'sign_in_bloc.dart';

class SignInState extends Equatable {
  const SignInState();

  @override
  List<Object> get props => [];
}

class SignInInitial extends SignInState {}

class LoadingSignInState extends SignInState {
  final bool isloading;
  const LoadingSignInState({required this.isloading});
  @override
  List<Object> get props => [isloading];
}

class ErrorSignINState extends SignInState {
  final String error;
  const ErrorSignINState({
    required this.error,
  });
}

class SucssesSignInState extends SignInState {}
