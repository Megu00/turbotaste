import 'package:bloc/bloc.dart';

import '../../models/cart_model.dart';



part 'cart_state.dart';

class CartCubit extends Cubit<CartState3> {
  CartCubit() : super(const CartState3(cartItem: []));

  void addItemToCart(CartModel cartModel) {
    List<CartModel> cartItem = List.from(state.cartItem);
    cartItem.add(cartModel);
    emit(CartState3(cartItem: cartItem));
  }

  void remouvefromcart(CartModel cartmodel) {
    List<CartModel> cartItem = List.from(state.cartItem);
    cartItem.removeWhere(
        (element) => cartmodel.foodModel.foodId == element.foodModel.foodId);
    emit(CartState3(cartItem: cartItem));
  }

  void increaswquantity(CartModel cartModel) {
    List<CartModel> cartItem = List.from(state.cartItem);

    int index = cartItem.indexWhere(
        (element) => cartModel.foodModel.foodId == element.foodModel.foodId);
    print(cartModel.foodModel.foodId);
    cartItem[index].quantite++;
    print(cartItem[index].foodModel.foodId);
    emit(CartState3(cartItem: cartItem));
  }

  void decreaswquantity(CartModel cartModel) {
    List<CartModel> cartItem = List.from(state.cartItem);

    int index = cartItem.indexWhere(
        (element) => cartModel.foodModel.foodId == element.foodModel.foodId);
    print(cartModel.foodModel.foodId);
    cartItem[index].quantite--;
    print(cartItem[index].foodModel.foodId);
    emit(CartState3(cartItem: cartItem));
  }
}
