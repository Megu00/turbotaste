import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../repositories/auth_repositories.dart';

part 'signup_event.dart';
part 'signup_state.dart';

class SignupBloc extends Bloc<SignupEvent, SignupState> {
  final AuthRepositories _authRepositories;

  SignupBloc({
    required AuthRepositories authRepositories,
  })  : _authRepositories = authRepositories,
        super(InitialSignupState()) {
    on<AddSignupEvent>(_signup);
  }

  _signup(AddSignupEvent event, Emitter<SignupState> emit) async {
    try {
      emit(const LoadingSignupState(isloading: true));
      await _authRepositories
          .creatuser(event.userEmail, event.userPass, event.userName)
          .then((value) {
        emit(const LoadingSignupState(isloading: false));
      }).timeout(const Duration(seconds: 30), onTimeout: () {
        emit(const LoadingSignupState(isloading: false));
      });

      //  emit(LoadingSignupState(isloading: false));
    } catch (e) {
      emit(ErrorSignupState(error: e.toString()));
    }
  }
}
