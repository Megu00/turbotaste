import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbotaste_delivery/widgets/custom_text.dart';

class OnBording2 extends StatelessWidget {
  const OnBording2({super.key});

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
              top: 110.h,
              child: Image.asset(
                'assets/images/onbording4.png',
              )),
          Positioned(
              right: 100.w,
              top: 80.h,
              child: Image.asset(
                'assets/images/onbording6.png',
              )),
          Positioned(
              right: 30.w,
              top: 250.h,
              child: Image.asset(
                'assets/images/onbording7.png',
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
                    text: 'Good Food For Good Moments',
                    fontWeight: FontWeight.bold,
                    size: 18.sp,
                  ),
                  SizedBox(
                    height: 5.h,
                  ),
                  CustomText(
                    textalign: TextAlign.center,
                    maxline: 2,
                    text: 'Taste Best Its On Time',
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
