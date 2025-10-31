
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../config/constances.dart';
import 'custom_text.dart';

class CustomBotton extends StatelessWidget {
  const CustomBotton({super.key, required this.botntext, this.function});
  final String botntext;
  final VoidCallback? function;
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: GestureDetector(
        onTap: function,
        child: Container(
          width: 280.w,
          height: 45.h,
          decoration: ShapeDecoration(
            color: redcolor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          ),
          child: Center(
            child: CustomText(
              text: botntext,
              size: 20.sp,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
