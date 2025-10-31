// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

import '../../models/food_model.dart';

abstract class CartEvent extends Equatable {
  const CartEvent();

  @override
  List<Object> get props => [];
}

class LoadCart extends CartEvent {}

class Addfood extends CartEvent {
  final FoodModel food;

  const Addfood({required this.food});

  @override
  List<Object> get props => [food];
}

class Removefood extends CartEvent {
  final int index;

  const Removefood(this.index);

  @override
  List<Object> get props => [index];
}

class IncreaseQuantity extends CartEvent {
  final FoodModel food;

  const IncreaseQuantity(this.food);

  @override
  List<Object> get props => [food];
}

class DecreaseQuantity extends CartEvent {
  final FoodModel food;

  const DecreaseQuantity(this.food);

  @override
  List<Object> get props => [food];
}


class ClearCartEvent extends CartEvent{}