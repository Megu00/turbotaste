import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../models/food_model.dart';
import '../../repositories/product_repository.dart';

part 'food_event.dart';
part 'food_state.dart';

class FoodBloc extends Bloc<FoodEvent, FoodState> {
  late final ProductReposotory _productReposotory;
  FoodBloc({required ProductReposotory productReposotory})
      : _productReposotory = productReposotory,
        super(LoadingFoodState()) {
    on<FoodEvent>((event, emit) async {
      try {
        final List<FoodModel> foods = await _productReposotory.getallproducts();

        emit(LoaddedFoodState(foods: foods));
      } catch (e) {
        print('fooods Error$e');
        emit(ErrorFoodState(errortext: e.toString()));
      }
    });
  }
}
