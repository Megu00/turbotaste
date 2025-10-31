// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'search_bloc.dart';

sealed class SearchState extends Equatable {
  const SearchState();

  @override
  List<Object> get props => [];
}

final class SearchInitial extends SearchState {}

class LoadingSearchState extends SearchState {}

class LoaddedSeachState extends SearchState {
  final List<FoodModel> foods;
  const LoaddedSeachState({
    required this.foods,
  });
  @override
  List<Object> get props => [foods];
}

class ErroreSearchState extends SearchState {
  final String errorText;
  const ErroreSearchState({
    required this.errorText,
  });
  @override
  List<Object> get props => [errorText];
}
