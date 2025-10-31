// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'category_bloc.dart';

sealed class CategoryState extends Equatable {
  const CategoryState();

  @override
  List<Object> get props => [];
}

final class CategoryInitial extends CategoryState {}

class LoadingCategoryState extends CategoryState {}

class LoaddedCategoryState extends CategoryState {
  final List<CategoryModel> categories;
  const LoaddedCategoryState({required this.categories});

  @override
  List<Object> get props => [categories];
}

class ErrorCategoryState extends CategoryState {
  final String errortext;
  const ErrorCategoryState({
    required this.errortext,
  });
}
