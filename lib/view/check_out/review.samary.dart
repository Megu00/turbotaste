import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:turbotaste_delivery/blocs/user/user_bloc.dart';
import 'package:turbotaste_delivery/config/checkout_calucul.dart';

import 'package:turbotaste_delivery/models/order_model.dart';
import 'package:turbotaste_delivery/repositories/payments.dart';
import 'package:turbotaste_delivery/view/check_out/order_complet_view.dart';

import 'package:turbotaste_delivery/view/check_out/summary_info_widget.dart';
import 'package:turbotaste_delivery/view/check_out/summary_widget.dart';
import 'package:uuid/uuid.dart';

import '../../blocs/cart/cart_bloc.dart';
import '../../blocs/cart/cart_state.dart';

import '../../widgets/custom_botton.dart';
import '../../widgets/custom_text.dart';

import 'package:intl/intl.dart';

class RewviewSmmary extends StatelessWidget {
  RewviewSmmary({super.key, required this.orderAdress});
  final String orderAdress;
  final CheckOutCalculate _calculate = CheckOutCalculate();

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    final CartState cartState = context.read<CartBloc>().state;
    return cartState.foods.isEmpty
        ? const OrderCompleteView()
        : Scaffold(
            body: SafeArea(
                minimum: EdgeInsets.symmetric(horizontal: 8.w),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 3.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(
                        height: 10.h,
                      ),
                      Row(
                        children: [
                          IconButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              icon: const Icon(Icons.arrow_back)),
                          CustomText(
                            text: 'Review Sammary',
                            size: 25.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 13.h,
                      ),
                      SizedBox(
                        height: size.height / 2.7,
                        width: size.width,
                        child: BlocBuilder<CartBloc, CartState>(
                          builder: (context, state) {
                            return ListView.builder(
                                itemCount: state.foods.length,
                                itemBuilder: (context, index) {
                                  return SummaryWidget(
                                    food: state.foods[index],
                                    index: index,
                                  );
                                });
                          },
                        ),
                      ),

                      const Spacer(),
                      const Divider(
                        color: Colors.grey,
                      ),
                      SumarryInfoWidget(
                          info: 'Amount',
                          content:
                              '\$${_calculate.subtotal(cartState.foods).toString()}'),
                      SumarryInfoWidget(
                          info: 'Order Date',
                          content:
                              DateFormat().add_Hms().format(DateTime.now())),
                      const SumarryInfoWidget(
                          info: 'Dlivery Charge', content: '\$15'),
                      SumarryInfoWidget(
                          info: 'Tax', content: '\$${_calculate.taxprice()}'),

                      SizedBox(
                        height: 20.h,
                      ),
                      SumarryInfoWidget(
                          info: 'Total',
                          content:
                              '\$${_calculate.gettotalprice(_calculate.subtotal(cartState.foods), _calculate.deliveryPrice(), _calculate.taxprice())}'),
                      //      SizedBox(height: 10.h,),
                      const Spacer(),
                      Container(
                          height: size.height / 10,
                          width: size.width,
                          margin: EdgeInsets.symmetric(
                              vertical: 7.h, horizontal: 3.w),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12.h),
                              border:
                                  Border.all(color: Colors.grey, width: 0.3)),
                          child: CustomBotton(
                            botntext: 'Continue',
                            function: () async {
                              final UserState userstate =
                                  context.read<UserBloc>().state;
                              if (userstate is LoaddedUserInfoState) {
                                final String orderId = const Uuid().v4();
                                final OrderModel userorder = OrderModel(
                                    orderId: orderId,
                                    tax: _calculate.taxprice(),
                                    deliveryprice: _calculate.deliveryPrice(),
                                    subtotal:
                                        _calculate.subtotal(cartState.foods),
                                    totalprice: _calculate.gettotalprice(
                                        _calculate.subtotal(cartState.foods),
                                        _calculate.deliveryPrice(),
                                        _calculate.taxprice()),
                                    userAdress: orderAdress,
                                    userId: userstate.userModel.userId,
                                    userEmail: userstate.userModel.useremail,
                                    username: userstate.userModel.username,
                                    userPhone: userstate.userModel.userphone,
                                    foods: cartState.foods
                                        .map(
                                            (e) => {'food name': e.productname})
                                        .toList());
                                await PaymentsServises().chechoutpaypalpayment(
                                    context,
                                    userstate.userModel.userId,
                                    userorder,
                                    cartState.foods);
                                await PaymentsServises().setpaymetStore(
                                    cartState.foods,
                                    userstate.userModel.userId,
                                    userorder,
                                    orderAdress,
                                    orderId);
                              }
                            },
                          ))
                    ],
                  ),
                )),
          );
  }
}
