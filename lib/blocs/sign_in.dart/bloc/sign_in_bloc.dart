import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../repositories/auth_repositories.dart';

part 'sign_in_event.dart';
part 'sign_in_state.dart';

class SignInBloc extends Bloc<SignInEvent, SignInState> {
  final AuthRepositories _authRepositories;

  SignInBloc({
    required AuthRepositories authRepositories,
  })  : _authRepositories = authRepositories,
        super(SignInInitial()) {
    on<EmailAndPasswordEvent>(signInWithEmailAndPassword);

    on<GoogleSignInpEvent>(
      (event, emit) async {
        try {
          emit(const LoadingSignInState(isloading: true));
          final User? user = await _authRepositories.signInWithGoogle();

          emit(SucssesSignInState());
        } catch (e) {
          print('this is the eroooooooooooor$e');
          emit(ErrorSignINState(error: e.toString()));
        }
      },
    );
  }

  signInWithEmailAndPassword(
      EmailAndPasswordEvent event, Emitter<SignInState> emit) async {
    try {
      emit(const LoadingSignInState(isloading: true));
      User? user = await _authRepositories.signInWithEmailAndPass(
        event.userEmail,
        event.userPass,
      );
      user != null
          ? emit(const LoadingSignInState(isloading: false))
          : emit(const ErrorSignINState(error: 'Ooops There Is Problem'));
    } catch (e) {
      emit(ErrorSignINState(error: e.toString()));
    }
  }
}
