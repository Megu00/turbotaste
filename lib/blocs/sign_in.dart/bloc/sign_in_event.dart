// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'sign_in_bloc.dart';

 class SignInEvent extends Equatable {
  const SignInEvent();

  @override
  List<Object> get props => [];
}

class EmailAndPasswordEvent extends SignInEvent {

  final String userEmail;
  final String userPass;
 const EmailAndPasswordEvent({
    required this.userEmail,
    required this.userPass,

  });
    @override
  List<Object> get props => [userEmail,userPass];
}
class GoogleSignInpEvent extends SignInEvent {




}


