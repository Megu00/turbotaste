import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbotaste_delivery/blocs/cart/cart_bloc.dart';
import 'package:turbotaste_delivery/blocs/cart/cart_event.dart';
import 'package:turbotaste_delivery/config/constances.dart';
import 'package:turbotaste_delivery/models/food_model.dart';
import 'package:turbotaste_delivery/widgets/custom_text.dart';

class SummaryWidget extends StatelessWidget {
  const SummaryWidget({super.key, required this.food, required this.index});
  final FoodModel food;
  final int index;
  @override
  Widget build(BuildContext context) {
    return Container(
        margin: EdgeInsets.only(bottom: 15.h),
        width: double.infinity,
        height: 120.h,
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
                        BlocProvider.of<CartBloc>(context)
                            .add(Removefood(index));
                      },
                      icon: const Icon(Icons.highlight_remove_outlined)),
                  CustomText(
                    text: food.productname,
                    fontWeight: FontWeight.bold,
                    size: 20.sp,
                  ),
                  Padding(
                    padding: EdgeInsets.only(left: 15.w, right: 15.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomText(
                          text: '\$${food.foodAuantite * food.productprice}',
                          size: 20.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ],
                    ),
                  ),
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
