import 'package:cached_network_image/cached_network_image.dart';

import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../config/constances.dart';
import '../../models/food_model.dart';
import '../../widgets/custom_text.dart';
import '../food_detail/food_details.dart';

class Popular extends StatelessWidget {
  const Popular({super.key, required this.foodModel});

  final FoodModel foodModel;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(
          builder: (context) {
            return FoodDetails(
              foodDetail: foodModel,
            );
          },
        ));
      },
      child: SizedBox(
          height: 170.h,
          width: MediaQuery.of(context).size.width,
          child: Stack(
            children: [
              Container(
                padding: EdgeInsets.only(left: 3.w),
                decoration: ShapeDecoration(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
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
                margin: EdgeInsets.only(
                  top: 45.h,
                ),
                height: 120.h,
                width: double.infinity,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 15.h,
                    ),
                    Row(
                      children: [
                        CustomText(
                          text: foodModel.productname,
                          size: 25.h,
                        ),
                        SizedBox(
                          width: 3.w,
                        ),
                        CustomText(
                          text: '\$${foodModel.productprice}',
                          fontWeight: FontWeight.bold,
                          size: 20.sp,
                          color: redcolor,
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 4.h,
                    ),
                    RatingBarIndicator(
                      itemSize: 23.h,
                      rating: foodModel.productrating.toDouble(),
                      itemCount: 5,
                      itemPadding: EdgeInsets.symmetric(horizontal: 3.w),
                      itemBuilder: (context, _) => const Icon(
                        Icons.star,
                        color: Colors.amber,
                      ),
                    )
                  ],
                ),
              ),
              Positioned(
                  top: 0.0,
                  right: 0.0,
                  child: SizedBox(
                      height: 113.h,
                      width: 110.w,
                      child: CachedNetworkImage(
                        imageUrl: foodModel.foodimage,
                        fit: BoxFit.contain,
                        placeholder: (context, url) {
                          return const Center(
                            child: CircularProgressIndicator(
                              color: greencolor,
                            ),
                          );
                        },
                      ))),
            ],
          )),
    );
  }
}
