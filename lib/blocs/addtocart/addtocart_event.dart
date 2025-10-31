// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'addtocart_bloc.dart';

sealed class AddtocartEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class AddFoodEvent extends AddtocartEvent {
  final FoodModel food;
  AddFoodEvent({
    required this.food,
  });
  @override
  List<Object> get props => [food];
}
