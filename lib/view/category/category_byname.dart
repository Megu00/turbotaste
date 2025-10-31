import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbotaste_delivery/view/food_detail/food_details.dart';
import 'package:turbotaste_delivery/view/home/popular.dart';

import '../../config/constances.dart';
import '../../models/food_model.dart';
import '../../widgets/custom_text.dart';

class CategorybynameView extends StatelessWidget {
  const CategorybynameView({
    super.key,
    required this.foods,
  });
  final List<FoodModel> foods;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea(
            minimum: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 20.h,
                ),
                Row(
                  children: [
                    SizedBox(
                      width: 5.w,
                    ),
                    IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        icon: const Icon(
                          Icons.arrow_back_rounded,
                          color: redcolor,
                          weight: 2,
                        )),
                    Padding(
                      padding: EdgeInsets.only(left: 6.w),
                      child: CustomText(
                        text: foods[0].productcategory,
                        size: 30.sp,
                        fontWeight: FontWeight.bold,
                        color: redcolor,
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 5.h,
                ),
                Expanded(
                    child: ListView.builder(
                  itemCount: foods.length,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    FoodDetails(foodDetail: foods[index]),
                              ));
                        },
                        child: Popular(foodModel: foods[index]));
                  },
                ))
              ],
            )));
  }
}
