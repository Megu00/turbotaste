import 'package:cached_network_image/cached_network_image.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive/hive.dart';

import '../../blocs/cart/cart_bloc.dart';
import '../../blocs/cart/cart_event.dart';
import '../../config/constances.dart';
import '../../models/food_model.dart';
import '../../widgets/custom_text.dart';
import 'botton_cart.dart';

class CartWidget extends StatelessWidget {
  const CartWidget(
      {super.key,
      required this.food,
      required this.foods,
      required this.cartbox,
      required this.index});
  final FoodModel food;
  final List<FoodModel> foods;
  final Box<FoodModel> cartbox;
  final int index;

  @override
  Widget build(
    BuildContext context,
  ) {
    return Container(
        margin: EdgeInsets.only(bottom: 10.h),
        width: double.infinity,
        height: 155.h,
        decoration: ShapeDecoration(
          color: Colors.white,
          shape: RoundedRectangleBorder(
            side: const BorderSide(width: 1, color: Color(0x66FABA2C)),
            borderRadius: BorderRadius.circular(20),
          ),
          shadows: const [
            BoxShadow(
              color: Color(0x19000000),
              blurRadius: 10,
              offset: Offset(0, 10),
              spreadRadius: 0,
            )
          ],
        ),
        child: Stack(
          children: [
            Padding(
              padding: EdgeInsets.all(8.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  IconButton(
                      onPressed: () {
                        //   widget.cartbox.deleteAt(widget.index);
                        context.read<CartBloc>().add(Removefood(index));
                      },
                      icon: const Icon(Icons.highlight_remove_outlined)),
                  CustomText(
                    text: food.productname,
                    fontWeight: FontWeight.bold,
                    size: 22.sp,
                  ),
                  CustomText(
                    text: food.productcategory,
                    fontWeight: FontWeight.w400,
                    size: 14.sp,
                  ),
                  Padding(
                    padding:
                        EdgeInsets.only(left: 15.w, right: 15.w, top: 12.h),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomText(
                          text: '\$${food.foodAuantite * food.productprice}',
                          size: 20.sp,
                          color: greencolor,
                          fontWeight: FontWeight.bold,
                        ),
                        Row(
                          children: [
                            BottonCart(
                              iconData: Icons.add,
                              onTap: () async {
                                context
                                    .read<CartBloc>()
                                    .add(IncreaseQuantity(food));
                              },
                              box: cartbox,
                            ),
                            SizedBox(
                              width: 10.w,
                            ),
                            CustomText(
                              text: food.foodAuantite.toString(),
                              size: 20.sp,
                              fontWeight: FontWeight.bold,
                            ),
                            SizedBox(
                              width: 10.w,
                            ),
                            BottonCart(
                              iconData: Icons.remove,
                              box: cartbox,
                              onTap: () {
                                context
                                    .read<CartBloc>()
                                    .add(DecreaseQuantity(food));
                              },
                            ),
                          ],
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
            Positioned(
              top: 00,
              right: 0,
              child: SizedBox(
                  height: 100.h,
                  width: 110.w,
                  child: CachedNetworkImage(
                    imageUrl: food.foodimage,
                    placeholder: (context, url) {
                      return const Center(
                        child: CircularProgressIndicator(
                          color: greencolor,
                        ),
                      );
                    },
                  )),
            )
          ],
        ));
  }
}
