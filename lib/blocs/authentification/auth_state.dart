// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';

enum AppStatus { unknown, authenticated, unauthenticated }

class AuthState extends Equatable {
  @override
  List<Object> get props => [];
}

class LoggedInState extends AuthState {
  final User? user;
  LoggedInState({
    required this.user,
  });
  @override
  List<Object> get props => [user!];
}

class LoggedOutState extends AuthState {}

class Auth2InitialState extends AuthState {}

class ErrorAuthState extends AuthState {
  final String error;
  ErrorAuthState({
    required this.error,
  });
}
