import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';

import '../../models/food_model.dart';
import 'cart_event.dart';
import 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  final Box<FoodModel> _cartBox;

  CartBloc(this._cartBox) : super(CartState(foods: _cartBox.values.toList())) {
    on<LoadCart>(
      (event, emit) {
        final List<FoodModel> foods = _cartBox.values.toList();
        emit(CartState(foods: foods));
      },
    );
    on<Addfood>(
      (event, emit) async {
        try {
          List<FoodModel> foods = _cartBox.values.toList();
          if (foods.any((element) => event.food.foodId == element.foodId) ==
              true) {
            print('Already');
          } else {
            print('Food Not In Cart');
          }
          //   await _cartBox.add(event.food);
          // emit(CartState(foods: _cartBox.values.toList()));
          //  print('Added');
        } catch (e) {
          print(e);
        }
      },
    );

    on<Removefood>((event, emit) async {
      //   final List<FoodModel> foods = _cartBox.values.toList();

      await _cartBox.deleteAt(event.index); // i can use this
      emit(CartState(foods: _cartBox.values.toList()));
      print('Remouvvved');
    });

    on<IncreaseQuantity>((event, emit) {
      final List<FoodModel> foods = _cartBox.values.toList();

      event.food.foodAuantite++;

      emit(CartState(foods: foods));
    });

    on<DecreaseQuantity>((event, emit) {
      final List<FoodModel> foods = _cartBox.values.toList();
      if (event.food.foodAuantite > 1) {
        event.food.foodAuantite--;
        event.food.save();
      }
      emit(CartState(foods: foods));
    });
    on<ClearCartEvent>((event, emit) {
      _cartBox.clear();
      emit(const CartState(foods: []));
    });
  }
}
