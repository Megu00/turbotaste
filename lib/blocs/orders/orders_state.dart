// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'orders_bloc.dart';

sealed class OrdersState extends Equatable {
  const OrdersState();

  @override
  List<Object> get props => [];
}

final class OrdersInitial extends OrdersState {}

class LoaddedOrdersState extends OrdersState {
  final List<OrderdetailsModel> userOrders;
  const LoaddedOrdersState({
    required this.userOrders,
  });
}

class ErrorOrdersState extends OrdersState {
  final String error;
  const ErrorOrdersState({
    required this.error,
  });
}
