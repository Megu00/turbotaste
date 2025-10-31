

import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../widgets/custom_text.dart';

class CategoryView extends StatelessWidget {
  const CategoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffE5E5E5),
      body: SizedBox.expand(
        child: Stack(
          children: [
            Positioned(
                top: 60.h,
                left: -25.w,
                child: Image.asset('assets/images/shape7.png')),
            Positioned(
                top: 110.h,
                left: 240.w,
                child: Image.asset('assets/images/shape8.png')),
            Positioned(
                top: 130.h,
                left: 280.w,
                child: Image.asset('assets/images/Ellipse 9.png')),
            Padding(
              padding: EdgeInsets.all(5.h),
              child: SizedBox(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 15.w, top: 35.h),
                      child: CustomText(
                        text: 'Hello User',
                        fontWeight: FontWeight.w400,
                        size: 18.sp,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: 67.w),
                      child: CustomText(
                        text: 'Donuts',
                        fontWeight: FontWeight.w400,
                        size: 30.sp,
                      ),
                    ),
                    SizedBox(
                      height: 40.h,
                    ),
                    //      const CategoryWidget(
                    //      desc:
                    //        'Want a delicious meal, but no time we will deliver it hot and yummy.',
                    //  price: 9.00,
                    //),
                    //const CategoryWidget(
                    // desc:
                    //    'Want a delicious meal, but no time we will deliver it hot and yummy.',
                    // price: 9.00,
                    //)
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
