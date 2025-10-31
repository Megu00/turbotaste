// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'add_adress_bloc.dart';

sealed class AddAdressState extends Equatable {
  const AddAdressState();

  @override
  List<Object> get props => [];
}

final class AddAdressInitial extends AddAdressState {}

class AdddSucssesAdress extends AddAdressState {}

class LoadingAddAdress extends AddAdressState {}

class AddAdressFailller extends AddAdressState {
  final String error;
  const AddAdressFailller({
    required this.error,
  });
}
