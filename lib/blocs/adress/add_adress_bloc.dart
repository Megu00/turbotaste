import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../repositories/user_repositories.dart';

part 'add_adress_event.dart';
part 'add_adress_state.dart';

class AddAdressBloc extends Bloc<AddAdressEvent, AddAdressState> {
  final UserRepositories _userRepositories;
  AddAdressBloc({required UserRepositories userRpositories})
      : _userRepositories = userRpositories,
        super(AddAdressInitial()) {
    on<AddUserAdress>((event, emit) async {
      try {
        emit(LoadingAddAdress());
        await _userRepositories.updateuseradres(
          event.userId,
          event.userAdress,
        );
        emit(AdddSucssesAdress());
      } catch (e) {
        emit(AddAdressFailller(error: '$e'));
      }
    });
  }
}
