// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'adduser_image_cubit.dart';

sealed class AdduserImageState extends Equatable {
  const AdduserImageState();

  @override
  List<Object> get props => [];
}

final class AdduserImageInitial extends AdduserImageState {}

class LoadingAddUserImage extends AdduserImageState {}

class LoaddedAddUserImage extends AdduserImageState {}

class ErrorAddUserImage extends AdduserImageState {
  final String errortext;
  const ErrorAddUserImage({
    required this.errortext,
  });
}
