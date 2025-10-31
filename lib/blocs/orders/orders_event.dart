// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'orders_bloc.dart';

sealed class OrdersEvent extends Equatable {
  const OrdersEvent();

  @override
  List<Object> get props => [];
}

class GetOrdersEvents extends OrdersEvent {}

class DeleteOrderEvent extends OrdersEvent {
  final OrderdetailsModel orderdetailsModel;
  const DeleteOrderEvent({
    required this.orderdetailsModel,
  });
  @override
  List<Object> get props => [orderdetailsModel];
}
