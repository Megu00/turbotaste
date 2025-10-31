
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../blocs/cubit/cart_cubit.dart';
import '../../config/constances.dart';
import '../../models/cart_model.dart';
import '../../models/food_model.dart';
import '../../widgets/custom_text.dart';

class CategoryWidget extends StatelessWidget {
  const CategoryWidget(
      {super.key, required this.foodModel, required this.quantite});
  final FoodModel foodModel;
  final int quantite;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        //  context.read<CartBloc>().add(RemouveFoodEvent(cartModel: cartModel));
      },
      child: Container(
          margin: EdgeInsets.only(bottom: 10.h),
          width: double.infinity,
          height: 150.h,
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
                    SizedBox(
                      height: 15.h,
                    ),
                    SizedBox(
                      height: 80.h,
                      width: 210.w,
                      child: CustomText(
                        text: '',
                        fontWeight: FontWeight.w300,
                        size: 15.sp,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(left: 15.w, right: 15.w),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          GestureDetector(
                            onTap: () {
                              context.read<CartCubit>().remouvefromcart(
                                  CartModel(
                                      foodModel: foodModel,
                                      quantite: quantite));
                            },
                            child: CustomText(
                              text: '\$ $quantite',
                              size: 20.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              context.read<CartCubit>().increaswquantity(
                                  CartModel(
                                      foodModel: foodModel,
                                      quantite: quantite));
                            },
                            child: Container(
                              width: 28.h,
                              height: 28.w,
                              decoration: ShapeDecoration(
                                color: const Color(0xFF4DB066),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(40),
                                ),
                              ),
                              child: const Center(
                                child: Icon(
                                  Icons.add,
                                  color: Colors.white,
                                ),
                              ),
                            ),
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
                      imageUrl: foodModel.foodimage,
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
          )),
    );
  }
}
