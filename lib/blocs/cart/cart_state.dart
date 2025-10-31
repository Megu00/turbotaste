// ignore_for_file: public_member_api_docs, sort_constructors_first


import '../../models/food_model.dart';

class CartState {
  final List<FoodModel> foods;
  const CartState({
    required this.foods,
  });
}
