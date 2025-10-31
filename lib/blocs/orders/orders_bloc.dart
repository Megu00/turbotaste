import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:turbotaste_delivery/models/order_details.dart';
import 'package:turbotaste_delivery/repositories/orders_repositories.dart';

part 'orders_event.dart';
part 'orders_state.dart';

class OrdersBloc extends Bloc<OrdersEvent, OrdersState> {
  late OrderRepositories orderRepositories;
  OrdersBloc(this.orderRepositories) : super(OrdersInitial()) {
    on<GetOrdersEvents>((event, emit) async {
      try {
        emit(OrdersInitial());
        List<OrderdetailsModel> userOrders =
            await orderRepositories.getuserorders();
        emit(LoaddedOrdersState(userOrders: userOrders));
      } catch (e) {
        emit(ErrorOrdersState(error: '$e'));
      }
    });

    on<DeleteOrderEvent>(
      (event, emit) async {
        emit(OrdersInitial());
        try {
          await orderRepositories
              .deleorder(event.orderdetailsModel)
              .whenComplete(
            () async {
              emit(LoaddedOrdersState(
                  userOrders: await orderRepositories.getuserorders()));
            },
          );
        } catch (e) {
          emit(ErrorOrdersState(error: '$e'));
        }
      },
    );
  }
}
