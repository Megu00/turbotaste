// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'food_bloc.dart';

sealed class FoodState extends Equatable {
  const FoodState();

  @override
  List<Object> get props => [];
}

final class FoodInitial extends FoodState {}

class LoadingFoodState extends FoodState {}

class LoaddedFoodState extends FoodState {
  final List<FoodModel> foods;
  const LoaddedFoodState({
    required this.foods,
  });
  @override
  List<Object> get props => [foods];
}

class ErrorFoodState extends FoodState {
  final String errortext;
  const ErrorFoodState({
    required this.errortext,
  });
}
