// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'add_adress_bloc.dart';

sealed class AddAdressEvent extends Equatable {
  const AddAdressEvent();

  @override
  List<Object> get props => [];
}

class AddUserAdress extends AddAdressEvent {
  final List userAdress;
  final String userId;

  const AddUserAdress({
    required this.userAdress,
    required this.userId,
  });
}
