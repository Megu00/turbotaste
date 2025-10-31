import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbotaste_delivery/widgets/custom_text.dart';

class OnBording3 extends StatelessWidget {
  const OnBording3({super.key});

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
              left: 60.w,
              top: 70.h,
              child: Image.asset(
                'assets/images/dash4.png',
              )),
          Positioned(
              right: 50.w,
              top: 190.h,
              child: Image.asset(
                'assets/images/onbording2.png',
              )),
          Positioned(
              left: 30.w,
              top: 310.h,
              child: Image.asset(
                'assets/images/shape8.png',
              )),
          Positioned(
            bottom: 250.h,
            left: 10.w,
            right: 10.w,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                children: [
                  CustomText(
                    text: 'Good Food Time',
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
