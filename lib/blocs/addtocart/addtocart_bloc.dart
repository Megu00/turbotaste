// ignore_for_file: public_member_api_docs, sort_constructors_first


import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';

import '../../models/food_model.dart';

part 'addtocart_event.dart';
part 'addtocart_state.dart';

class AddtocartBloc extends Bloc<AddtocartEvent, AddtocartState> {
  final Box<FoodModel> cartBox;
  AddtocartBloc({required this.cartBox}) : super(AddtocartInitial()) {
    on<AddFoodEvent>((event, emit) async {
      try {
        emit(LoadingAddSatate());
        final List<FoodModel> foods = cartBox.values.toList();
        if (foods.any((food) => food.foodId == event.food.foodId) == true) {
          int index =
              foods.indexWhere((food) => food.foodId == event.food.foodId);
          foods.elementAt(index).foodAuantite++;
        } else {
          await cartBox.add(event.food);
        }
        emit(AddSucsses());
      } catch (e) {
        emit(AddFailler(error: '$e'));
      }
    });
  }
}
