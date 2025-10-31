import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:cached_network_image/cached_network_image.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbotaste_delivery/main.dart';

import '../../blocs/addtocart/addtocart_bloc.dart';
import '../../blocs/cart/cart_bloc.dart';
import '../../blocs/cart/cart_event.dart';
import '../../config/constances.dart';
import '../../models/food_model.dart';
import '../../widgets/custom_botton.dart';
import '../../widgets/custom_text.dart';

class FoodDetails extends StatefulWidget {
  const FoodDetails({super.key, required this.foodDetail});
  final FoodModel foodDetail;

  @override
  State<FoodDetails> createState() => _FoodDetailsState();
}

double ratingvalue = 0.0;

class _FoodDetailsState extends State<FoodDetails> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Stack(
      children: [
        Positioned(
            top: 60.h,
            right: 35.w,
            child: Image.asset('assets/images/shape12.png')),
        Positioned(
            bottom: 330.h,
            right: 20.w,
            child: Image.asset('assets/images/shape10.png')),
        Positioned(
            bottom: 270.h,
            left: 20.w,
            child: Image.asset('assets/images/shape11.png')),
        Padding(
          padding: EdgeInsets.all(5.h),
          child: SizedBox.expand(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Padding(
                  padding:
                      EdgeInsets.symmetric(vertical: 28.h, horizontal: 5.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          icon: Icon(
                            Icons.arrow_back,
                            color: redcolor,
                            size: 30.h,
                            weight: 25.h,
                          )),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(left: 32.w),
                  child: CustomText(
                    text: widget.foodDetail.productname,
                    fontWeight: FontWeight.bold,
                    size: 30.sp,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(left: 32.w),
                  child: CustomText(
                    text: '\$${widget.foodDetail.productprice}',
                    fontWeight: FontWeight.bold,
                    size: 28.sp,
                    color: const Color(0xff5200FF),
                  ),
                ),
                SizedBox(
                  height: 21.h,
                ),
                Center(
                    child: SizedBox(
                  height: 160.h,
                  width: 160.w,
                  child: CachedNetworkImage(
                    imageUrl: widget.foodDetail.foodimage,
                    fit: BoxFit.fill,
                    placeholder: (context, url) {
                      return const Center(
                        child: CircularProgressIndicator(
                          color: redcolor,
                        ),
                      );
                    },
                  ),
                )),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                  child: CustomText(
                    text: 'Description',
                    size: 22.sp,
                    color: greencolor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 14.w),
                  child: CustomText(
                    text: widget.foodDetail.productdesc,
                    size: 20.sp,
                    maxline: 5,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(
                  height: 10.h,
                ),
                InkWell(
                  onTap: () async {
                    showratingdialog(context, widget.foodDetail,
                        (double value) {
                      setState(() {
                        ratingvalue = value;
                        print(ratingvalue);
                      });
                    }, () async {
                      await rateproduct(widget.foodDetail, ratingvalue);
                      print('Rrrrrrrrrrrrrrrating');
                    });
                  },
                  child: RatingBarIndicator(
                    itemSize: 30.h,
                    rating: widget.foodDetail.productrating.toDouble(),
                    itemCount: 5,
                    itemPadding: EdgeInsets.symmetric(horizontal: 3.w),
                    itemBuilder: (context, _) => const Icon(
                      Icons.star,
                      color: Colors.amber,
                    ),
                  ),
                ),
                const Spacer(),
                BlocConsumer<AddtocartBloc, AddtocartState>(
                  listener: (context, state) {
                    if (state is AddSucsses) {
                      final snackbar = AnimatedSnackBar(
                        animationDuration: const Duration(milliseconds: 2000),
                        duration: const Duration(milliseconds: 2000),
                        builder: ((context) {
                          return Container(
                            padding: EdgeInsets.all(3.h),
                            decoration: BoxDecoration(
                                color: Colors.green[100],
                                borderRadius: BorderRadius.circular(12)),
                            height: 50.h,
                            child: Center(
                                child: CustomText(
                              text: 'Food Added',
                              fontWeight: FontWeight.w300,
                              size: 20.sp,
                            )),
                          );
                        }),
                      );
                      snackbar.show(context);
                    }
                    if (state is AddFailler) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('There Is Error'),
                          duration: Duration(milliseconds: 300),
                        ),
                      );
                    }
                  },
                  builder: (context, state) {
                    return CustomBotton(
                      botntext: 'Add To Cart',
                      function: () async {
                        //  await _cartBox.add(foodDetail);
                        context
                            .read<AddtocartBloc>()
                            .add(AddFoodEvent(food: widget.foodDetail));
                        context.read<CartBloc>().add(LoadCart());
                      },
                    );
                  },
                ),
                SizedBox(
                  height: 15.h,
                )
              ],
            ),
          ),
        )
      ],
    ));
  }

  showratingdialog(BuildContext context, FoodModel foodDetail,
      Function(double) onchange, Function()? ratefunction) {
    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          content: SizedBox(
              height: 300.h,
              width: 200.w,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  RatingBar.builder(
                      maxRating: 5.0,
                      itemCount: 5,
                      itemBuilder: (context, index) {
                        return const Icon(
                          Icons.star,
                          color: Colors.amber,
                        );
                      },
                      onRatingUpdate: onchange),
                  SizedBox(
                    height: 35.h,
                  ),
                  CustomBotton(
                    botntext: 'Rate Now',
                    function: ratefunction,
                  )
                ],
              )),
        );
      },
    );
  }

  Future rateproduct(FoodModel food, double value) async {
    try {
      await firebaseFirestore
          .collection('food')
          .doc(food.foodId)
          .update({'food rating': value});
    } catch (e) {
      print(e);
    }
  }
}
