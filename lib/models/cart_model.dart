// ignore_for_file: public_member_api_docs, sort_constructors_first


import 'food_model.dart';

class CartModel {
  late FoodModel foodModel;
  late int quantite;
  CartModel({
    required this.foodModel,
    required this.quantite,
  });

  CartModel copyWith({
    FoodModel? foodModel,
    int? quantite,
  }) {
    return CartModel(
      foodModel: foodModel ?? this.foodModel,
      quantite: quantite ?? this.quantite,
    );
  }

  void increament() => quantite++;
  void decrement() => quantite--;
}
