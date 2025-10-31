import 'package:cached_network_image/cached_network_image.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:turbotaste_delivery/blocs/orders/orders_bloc.dart';
import 'package:turbotaste_delivery/config/constances.dart';
import 'package:turbotaste_delivery/main.dart';
import 'package:turbotaste_delivery/models/order_details.dart';

import 'package:turbotaste_delivery/repositories/orders_repositories.dart';
import 'package:turbotaste_delivery/view/orders/delete_order_dialog.dart';
import 'package:turbotaste_delivery/view/orders/empty_orders.dart';
import 'package:turbotaste_delivery/widgets/shimmer_loading.dart';
import 'package:turbotaste_delivery/view/orders/order_bottom_sheet.dart';
import 'package:turbotaste_delivery/view/orders/track_orderView.dart';
import 'package:turbotaste_delivery/widgets/custom_text.dart';

class UserOrdersView extends StatelessWidget {
  UserOrdersView({super.key});
  final GlobalKey<RefreshIndicatorState> _refreshIndicatorKey =
      GlobalKey<RefreshIndicatorState>();

  Future<void> clearallorder(OrderdetailsModel orderdetailModel) async {
    await firebaseFirestore
        .collection('orders')
        .doc(orderdetailModel.orderId)
        .delete();
  }

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    return BlocProvider(
      create: (context) =>
          OrdersBloc(OrderRepositories())..add(GetOrdersEvents()),
      child: BlocBuilder<OrdersBloc, OrdersState>(
        builder: (context, state) {
          if (state is OrdersInitial) {
            return const ShimmerLoading();
          }

          if (state is LoaddedOrdersState) {
            if (state.userOrders.isEmpty) {
              return const EmptyOrders();
            }

            return DefaultTabController(
                length: 2,
                child: Scaffold(
                  floatingActionButton: FloatingActionButton(
                      child: const Center(
                        child: Icon(Icons.refresh),
                      ),
                      onPressed: () async {}),
                  appBar: AppBar(
                      leading: IconButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          icon: const Icon(Icons.arrow_back)),
                      title: CustomText(
                        text: 'Orders',
                        size: 20.sp,
                        fontWeight: FontWeight.bold,
                      ),
                      bottom: TabBar(tabs: <Widget>[
                        Tab(
                          icon: CustomText(
                            text: 'Active',
                            size: 19.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Tab(
                          icon: CustomText(
                            text: 'Completed',
                            size: 19.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ])),
                  body: TabBarView(children: [
                    RefreshIndicator(
                      key: _refreshIndicatorKey,
                      onRefresh: () {
                        return Future.delayed(
                          const Duration(milliseconds: 100),
                          () =>
                              context.read<OrdersBloc>().add(GetOrdersEvents()),
                        );
                      },
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 5.h, vertical: 5.h),
                        child: Column(
                          children: [
                            SizedBox(
                              height: 15.h,
                            ),
                            Expanded(
                                child: ListView.separated(
                                    itemBuilder: (context, index) {
                                      final OrderdetailsModel userOrders =
                                          state.userOrders[index];
                                      return Container(
                                          margin: EdgeInsets.symmetric(
                                              horizontal: 4.w),
                                          padding: EdgeInsets.all(4.h),
                                          height: 100.h,
                                          width: size.width,
                                          child: Row(
                                            children: [
                                              CachedNetworkImage(
                                                fit: BoxFit.fill,
                                                height: 57.h,
                                                width: 60.w,
                                                imageUrl:
                                                    userOrders.foodocimage,
                                                progressIndicatorBuilder:
                                                    (context, url,
                                                            downloadProgress) =>
                                                        Center(
                                                  child:
                                                      CircularProgressIndicator(
                                                          color: greencolor,
                                                          value:
                                                              downloadProgress
                                                                  .progress),
                                                ),
                                                errorWidget:
                                                    (context, url, error) =>
                                                        const Icon(Icons.error),
                                              ),
                                              SizedBox(
                                                width: 7.w,
                                              ),
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                children: [
                                                  IconButton(
                                                      onPressed: () async {
                                                        await deleteorderdialog(
                                                            context,
                                                            state.userOrders[
                                                                index],
                                                            context.read<
                                                                OrdersBloc>());

                                                        // context.read<OrdersBloc>().add(DeleteOrderEvent(orderdetailsModel:state.userOrders[index]));
                                                      },
                                                      icon: const Icon(Icons
                                                          .highlight_remove_outlined)),
                                                  CustomText(
                                                    text: userOrders
                                                        .prodocuctname,
                                                    size: 18.sp,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                  CustomText(
                                                    text:
                                                        '${userOrders.prodocuctcategory} \$${userOrders.prodocuctprice}',
                                                    size: 16.sp,
                                                    fontWeight: FontWeight.w400,
                                                  )
                                                ],
                                              ),
                                              const Spacer(),
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.end,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.end,
                                                children: [
                                                  GestureDetector(
                                                    onTap: () {
                                                      Navigator.push(
                                                          context,
                                                          MaterialPageRoute(
                                                              builder: (context) =>
                                                                  TrackOrderView(
                                                                    ordersDetail:
                                                                        state.userOrders[
                                                                            index],
                                                                  )));
                                                    },
                                                    child: GestureDetector(
                                                      onTap: () async =>
                                                          await orderbottomsheet(
                                                              context,
                                                              size,
                                                              state.userOrders[
                                                                  index]),
                                                      child: Container(
                                                        height: 33.h,
                                                        width: 80.w,
                                                        decoration: BoxDecoration(
                                                            color: greencolor,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        15.h)),
                                                        child: Center(
                                                            child: CustomText(
                                                          text: 'Track Orders',
                                                          color: Colors.white,
                                                          size: 14.sp,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        )),
                                                      ),
                                                    ),
                                                  )
                                                ],
                                              )
                                            ],
                                          ));
                                    },
                                    separatorBuilder: (context, index) {
                                      return Padding(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 7.w),
                                        child: const Divider(
                                          color: greencolor,
                                          thickness: 0.3,
                                        ),
                                      );
                                    },
                                    itemCount: state.userOrders.length))
                          ],
                        ),
                      ),
                    ),
                    Center(
                      child: CircularProgressIndicator(
                        color: Colors.grey.shade300,
                      ),
                    )
                  ]),
                ));
          }
          if (state is ErrorOrdersState) {
            return Scaffold(
              body: Center(
                child: CustomText(
                  text: state.error,
                  size: 18.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
            );
          }
          return const Scaffold(
            body: SizedBox.expand(),
          );
        },
      ),
    );
  }

  Future trackOrder(
    BuildContext context,
    Map orderStatus,
  ) {
    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
            content: Center(
          child: CustomText(
            text: orderStatus['Delivered'].toString(),
          ),
        ));
      },
    );
  }
}
