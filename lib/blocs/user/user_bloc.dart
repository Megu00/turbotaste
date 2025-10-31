import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../models/user_model.dart';
import '../../repositories/user_repositories.dart';

part 'user_event.dart';
part 'user_state.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  late final UserRepositories _userrepositories;
  UserBloc({required UserRepositories userRepositories})
      : _userrepositories = userRepositories,
        super(LoadingUserState()) {
    on<GetUserInfoEevent>((event, emit) async {
      try {
        emit(LoadingUserState());
        UserModel user = await _userrepositories.getUserInfo(event.userdocId);
        emit(LoaddedUserInfoState(userModel: user));
      } catch (e) {
        print(e);
        emit(ErrorUserState(errorText: e.toString()));
      }
    });
  }
}
