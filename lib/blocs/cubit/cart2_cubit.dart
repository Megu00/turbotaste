import 'package:bloc/bloc.dart';

import '../../models/cart_model.dart';
import '../../models/food_model.dart';



part 'cart2_state.dart';

class Cart2Cubit extends Cubit<Cart2State> {
  Cart2Cubit() : super(const Cart2State({}));

  void addfood(FoodModel foodModel) {
    Map<String, CartModel> cartItem = Map.from(state.cartItem);
    cartItem[foodModel.foodId] = CartModel(foodModel: foodModel, quantite: 1);
  }
}
