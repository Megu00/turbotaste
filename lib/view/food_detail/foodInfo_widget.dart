
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../config/constances.dart';
import '../../widgets/custom_text.dart';

class FoodInfoWidget extends StatelessWidget {
  const FoodInfoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: 15.w,
      ),
      height: 73.h,
      width: double.infinity,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(15.h)),
          border: Border.all(color: greencolor)),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 27.w),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomText(
                  text: 'calories',
                  size: 20.sp,
                  fontWeight: FontWeight.w300,
                ),
                CustomText(
                  text: '800 c',
                  size: 21.sp,
                  fontWeight: FontWeight.bold,
                )
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomText(
                  text: 'calories',
                  size: 20.sp,
                  fontWeight: FontWeight.w300,
                ),
                CustomText(
                  text: '800 c',
                  size: 21.sp,
                  fontWeight: FontWeight.bold,
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
