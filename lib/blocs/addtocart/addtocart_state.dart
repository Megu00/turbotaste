// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'addtocart_bloc.dart';

sealed class AddtocartState extends Equatable {
  const AddtocartState();

  @override
  List<Object> get props => [];
}

class AddtocartInitial extends AddtocartState {}

class LoadingAddSatate extends AddtocartState {}

class AddSucsses extends AddtocartState {}

class AddFailler extends AddtocartState {
  final String error;
  const AddFailler({
    required this.error,
  });
}
