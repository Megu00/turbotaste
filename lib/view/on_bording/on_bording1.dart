import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbotaste_delivery/widgets/custom_text.dart';

class OnBording1 extends StatelessWidget {
  const OnBording1({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Stack(
        children: [
          Column(
            children: [
              SizedBox(
                height: 100.h,
              ),
              Align(
                  alignment: Alignment.topCenter,
                  child: Image.asset(
                    'assets/images/drive.png',
                    height: 300.h,
                    width: 300.w,
                  ))
            ],
          ),
          Positioned(
              left: 15.w,
              top: 220.h,
              child: Image.asset(
                'assets/images/onbording1.png',
              )),
          Positioned(
              right: 150.w,
              top: 50.h,
              child: Image.asset(
                'assets/images/onbording2.png',
              )),
          Positioned(
              right: 30.w,
              top: 150.h,
              child: Image.asset(
                'assets/images/onbording3.png',
              )),
          Positioned(
            bottom: 250.h,
            left: 20.w,
            right: 20.w,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                children: [
                  CustomText(
                    text: 'Fatest Food Delivery',
                    fontWeight: FontWeight.bold,
                    size: 18.sp,
                  ),
                  SizedBox(
                    height: 5.h,
                  ),
                  CustomText(
                    textalign: TextAlign.center,
                    maxline: 2,
                    text:
                        'Want delicious meal but no time we will deliver it hot and yummy',
                    size: 15.sp,
                    fontWeight: FontWeight.w400,
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
