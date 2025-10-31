import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:turbotaste_delivery/models/food_model.dart';
import 'package:turbotaste_delivery/repositories/product_repository.dart';

part 'search_event.dart';
part 'search_state.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  late final ProductReposotory _productReposotory;
  SearchBloc({required ProductReposotory productRepo})
      : _productReposotory = productRepo,
        super(SearchInitial()) {
    on<GetSearchEvent>((event, emit) async {
      emit(LoadingSearchState());
      try {
        List<FoodModel> searchFood =
            await _productReposotory.searchfoods(event.query);
        emit(LoaddedSeachState(foods: searchFood));
      } catch (e) {
        emit(ErroreSearchState(errorText: e.toString()));
      }
    });
    on<RandomSearchEvent>((event, emit) async {
      emit(LoadingSearchState());
      try {
        List<FoodModel> searchFood = await _productReposotory.randomsearch();
        emit(LoaddedSeachState(foods: searchFood));
      } catch (e) {
        emit(ErroreSearchState(errorText: e.toString()));
      }
    });
  }
}
