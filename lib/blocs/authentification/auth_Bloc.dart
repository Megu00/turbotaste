import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:turbotaste_delivery/blocs/authentification/auth_event.dart';
import 'package:turbotaste_delivery/main.dart';

import '../../repositories/auth_repositories.dart';
import '../user/user_bloc.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepositories _authRepositories;
  final UserBloc _userBloc;
  late StreamSubscription<User?>? _authSubscription;
  AuthBloc(
      {required AuthRepositories authRepositories, required UserBloc userBloc})
      : _authRepositories = authRepositories,
        _userBloc = userBloc,
        super(Auth2InitialState()) {
    _authSubscription = _authRepositories.userChanges.listen((user) async {
      add(AuthUserChanged(user: user));

      print('userrrr founnnndedd${user!.uid}');
    });

    on<AuthUserChanged>((event, emit) async {
      try {
        if (event.user != null) {
          emit(LoggedInState(user: event.user));
          _userBloc.add(GetUserInfoEevent(
              userdocId: event.user?.uid ?? firebaseAuth.currentUser!.uid));
        } else {
          emit(LoggedOutState());
        }
      } catch (e) {
        emit(ErrorAuthState(error: e.toString()));
      }
    });
    on<AuthUserSignOut>((event, emit) async {
      try {
        await _authRepositories.sigoutuser();

        emit(LoggedOutState());
      } catch (e) {
        emit(LoggedOutState());
      }
    });
  }
  @override
  Future<void> close() {
    _authSubscription!.cancel();
    return super.close();
  }
}
