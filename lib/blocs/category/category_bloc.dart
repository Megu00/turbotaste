import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../models/category_model.dart';
import '../../repositories/product_repository.dart';
import '../authentification/auth_state.dart';



part 'category_event.dart';
part 'category_state.dart';

class CategoryBloc extends Bloc<CategoryEvent, CategoryState> {
  final ProductReposotory _productReposotory;
  late final StreamSubscription<AuthState> streamSubscription;

  CategoryBloc({
    required ProductReposotory productRepository,
  })  : _productReposotory = productRepository,
        super(LoadingCategoryState()) {
    on<GetCategoriesEvent>((event, emit) async {
      try {
        List<CategoryModel>? categories = await _productReposotory.getproduct();
        emit(LoaddedCategoryState(categories: categories));
      } catch (e) {
        emit(ErrorCategoryState(errortext: e.toString()));
      }
    });
  }
}
