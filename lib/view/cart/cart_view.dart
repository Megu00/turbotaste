import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hive_flutter/adapters.dart';
import 'package:turbotaste_delivery/config/checkout_calucul.dart';
import 'package:turbotaste_delivery/view/check_out/chose_adress.dart';

import '../../blocs/cart/cart_bloc.dart';
import '../../blocs/cart/cart_state.dart';
import '../../config/constances.dart';
import '../../models/food_model.dart';
import '../../widgets/custom_botton.dart';
import '../../widgets/custom_text.dart';
import 'cart_widget.dart';

class CartView extends StatelessWidget {
  CartView({super.key});
  final _cartBox = Hive.box<FoodModel>('CartBox');
  final CheckOutCalculate _calculate = CheckOutCalculate();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SizedBox.expand(
      child: Stack(
        children: [
          Positioned(
              top: 0.h,
              left: 0.w,
              child: Image.asset(
                'assets/images/shape7.png',
                height: 140.h,
                width: 140.w,
              )),
          Positioned(
            left: 10.w,
            top: 20.h,
            child: CustomText(
              text: 'Cart',
              fontWeight: FontWeight.bold,
              size: 30.sp,
            ),
          ),
          Padding(
              padding: EdgeInsets.all(5.h),
              child: BlocBuilder<CartBloc, CartState>(
                builder: (context, state) {
                  if (state.foods.isEmpty) {
                    return Center(
                        child: CustomText(
                      text: 'Ther Is No Item In Your Crat',
                      size: 18.sp,
                      fontWeight: FontWeight.bold,
                    ));
                  }

                  return SafeArea(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 55.h,
                        ),
                        SizedBox(
                          height: MediaQuery.of(context).size.height / 1.6,
                          width: MediaQuery.of(context).size.width,
                          child: ListView.builder(
                            padding: const EdgeInsets.all(00),
                            itemCount: state.foods.length,
                            itemBuilder: (context, index) {
                              return CartWidget(
                                food: state.foods[index],
                                foods: state.foods,
                                index: index,
                                cartbox: _cartBox,
                              );
                            },
                          ),
                        ),

                        Row(
                          children: [
                            SizedBox(
                              width: 7.w,
                            ),
                            CustomText(
                              text: 'Totale Price',
                              fontWeight: FontWeight.w600,
                              size: 17.sp,
                            ),
                            SizedBox(
                              width: 3.w,
                            ),
                            CustomText(
                              text: '\$${_calculate.subtotal(state.foods)}',
                              fontWeight: FontWeight.bold,
                              size: 27.sp,
                              color: bluecolor,
                            ),
                          ],
                        ),
                        const Spacer(),
                        CustomBotton(
                          botntext: 'CheCk Out',
                          function: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const ChoseAdress(),
                                ));
                          },
                        )
                        //  const Center(child: CustomBotton(botntext: 'Checkout'))
                      ],
                    ),
                  );
                },
              )),
        ],
      ),
    ));
  }

  double total(List<FoodModel> foods) {
    double total = 0.0;
    total = foods.fold(
        00,
        (total, food) =>
            total + (total + food.foodAuantite * food.productprice));
    return total;
  }
}
